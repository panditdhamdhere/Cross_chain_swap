use near_sdk::borsh::{BorshDeserialize, BorshSerialize};
use near_sdk::collections::{LookupMap, UnorderedMap};
use near_sdk::json_types::{U128, U64};
use near_sdk::serde::{Deserialize, Serialize};
use near_sdk::{env, near_bindgen, AccountId, PanicOnDefault, Promise, Gas, NearToken};

#[derive(BorshDeserialize, BorshSerialize, Serialize, Deserialize, Clone)]
pub struct Swap {
    pub user: AccountId,
    pub from_token: AccountId,
    pub to_token: AccountId,
    pub from_amount: U128,
    pub to_amount: U128,
    pub deadline: U64,
    pub executed: bool,
    pub cancelled: bool,
}

#[derive(BorshDeserialize, BorshSerialize, Serialize, Deserialize)]
pub struct TokenInfo {
    pub symbol: String,
    pub decimals: u8,
    pub total_supply: U128,
}

#[near_bindgen]
#[derive(BorshDeserialize, BorshSerialize, PanicOnDefault)]
pub struct CrossChainBridge {
    pub owner_id: AccountId,
    pub swaps: UnorderedMap<String, Swap>,
    pub supported_tokens: LookupMap<AccountId, TokenInfo>,
    pub fees: LookupMap<AccountId, U128>,
    pub swap_count: u64,
}

#[near_bindgen]
impl CrossChainBridge {
    #[init]
    pub fn new(owner_id: AccountId) -> Self {
        Self {
            owner_id,
            swaps: UnorderedMap::new(b"s"),
            supported_tokens: LookupMap::new(b"t"),
            fees: LookupMap::new(b"f"),
            swap_count: 0,
        }
    }

    pub fn initiate_swap(
        &mut self,
        from_token: AccountId,
        to_token: AccountId,
        from_amount: U128,
        to_amount: U128,
        deadline: U64,
    ) -> String {
        assert!(self.supported_tokens.contains_key(&from_token), "Token not supported");
        assert!(self.supported_tokens.contains_key(&to_token), "Token not supported");
        assert!(deadline.0 >= env::block_timestamp() + 300_000_000_000, "Deadline too short");
        assert!(deadline.0 <= env::block_timestamp() + 3_600_000_000_000, "Deadline too long");
        assert!(from_amount.0 > 0, "Amount must be greater than 0");

        let swap_id = format!("{}_{}", env::predecessor_account_id(), self.swap_count);
        self.swap_count += 1;

        let swap = Swap {
            user: env::predecessor_account_id(),
            from_token: from_token.clone(),
            to_token: to_token.clone(),
            from_amount,
            to_amount,
            deadline,
            executed: false,
            cancelled: false,
        };

        self.swaps.insert(&swap_id, &swap);

        // Transfer tokens from user to contract
        let _transfer_promise = Promise::new(from_token).function_call(
            "ft_transfer_call".to_string(),
            serde_json::to_vec(&serde_json::json!({
                "receiver_id": env::current_account_id(),
                "amount": from_amount.0.to_string(),
                "msg": swap_id
            })).unwrap(),
            NearToken::from_yoctonear(1),
            Gas::from_gas(env::prepaid_gas().as_gas() / 4),
        );

        swap_id
    }

    pub fn execute_swap(&mut self, swap_id: String) {
        let mut swap = self.swaps.get(&swap_id).expect("Swap does not exist");
        assert!(!swap.executed, "Swap already executed");
        assert!(!swap.cancelled, "Swap already cancelled");
        assert!(env::block_timestamp() <= swap.deadline.0, "Swap expired");

        swap.executed = true;
        self.swaps.insert(&swap_id, &swap);

        // Transfer tokens to user
        Promise::new(swap.to_token).function_call(
            "ft_transfer".to_string(),
            serde_json::to_vec(&serde_json::json!({
                "receiver_id": swap.user,
                "amount": swap.to_amount.0.to_string()
            })).unwrap(),
            NearToken::from_yoctonear(1),
            Gas::from_gas(env::prepaid_gas().as_gas() / 4),
        );
    }

    pub fn cancel_swap(&mut self, swap_id: String) {
        let mut swap = self.swaps.get(&swap_id).expect("Swap does not exist");
        assert!(swap.user == env::predecessor_account_id(), "Not swap owner");
        assert!(!swap.executed, "Swap already executed");
        assert!(!swap.cancelled, "Swap already cancelled");
        assert!(env::block_timestamp() > swap.deadline.0, "Swap not expired");

        swap.cancelled = true;
        self.swaps.insert(&swap_id, &swap);

        // Return tokens to user
        Promise::new(swap.from_token).function_call(
            "ft_transfer".to_string(),
            serde_json::to_vec(&serde_json::json!({
                "receiver_id": swap.user,
                "amount": swap.from_amount.0.to_string()
            })).unwrap(),
            NearToken::from_yoctonear(1),
            Gas::from_gas(env::prepaid_gas().as_gas() / 4),
        );
    }

    pub fn set_token_support(&mut self, token: AccountId, symbol: String, decimals: u8, total_supply: U128) {
        assert!(env::predecessor_account_id() == self.owner_id, "Only owner can call this");
        
        let token_info = TokenInfo {
            symbol,
            decimals,
            total_supply,
        };
        
        self.supported_tokens.insert(&token, &token_info);
    }

    pub fn set_fee(&mut self, token: AccountId, fee: U128) {
        assert!(env::predecessor_account_id() == self.owner_id, "Only owner can call this");
        self.fees.insert(&token, &fee);
    }

    pub fn get_swap(&self, swap_id: String) -> Option<Swap> {
        self.swaps.get(&swap_id)
    }

    pub fn get_supported_tokens(&self) -> Vec<(AccountId, TokenInfo)> {
        // For now, return empty vector since LookupMap doesn't have iter method
        // In a real implementation, you would need to track tokens separately
        vec![]
    }
} 