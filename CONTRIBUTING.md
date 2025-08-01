# Contributing to DeFi Unite Platform

Thank you for your interest in contributing to DeFi Unite Platform! This document provides guidelines and information for contributors.

## 🤝 How to Contribute

### 1. Fork and Clone
```bash
# Fork the repository on GitHub
# Then clone your fork
git clone https://github.com/yourusername/defi-unite-platform.git
cd defi-unite-platform
```

### 2. Set Up Development Environment
```bash
# Install dependencies
npm install
cd frontend && npm install
cd ../backend && npm install
cd ../contracts/ethereum && forge install
cd ../contracts/near/bridge && cargo build --target wasm32-unknown-unknown --release
```

### 3. Create a Feature Branch
```bash
git checkout -b feature/your-feature-name
```

### 4. Make Your Changes
- Follow the coding standards below
- Write tests for new functionality
- Update documentation as needed

### 5. Test Your Changes
```bash
# Run all tests
npm test
cd frontend && npm test
cd ../backend && npm test
cd ../contracts/ethereum && forge test
cd ../contracts/near/bridge && cargo test
```

### 6. Commit Your Changes
```bash
# Use conventional commits
git commit -m "feat: add new swap functionality"
git commit -m "fix: resolve token balance display issue"
git commit -m "docs: update API documentation"
```

### 7. Push and Create Pull Request
```bash
git push origin feature/your-feature-name
# Create PR on GitHub
```

## 📋 Coding Standards

### TypeScript/JavaScript
- Use TypeScript for all new code
- Follow ESLint configuration
- Use meaningful variable and function names
- Add JSDoc comments for public functions
- Keep functions small and focused

### React Components
- Use functional components with hooks
- Follow the component structure in `frontend/src/components/`
- Use TypeScript interfaces for props
- Implement proper error handling

### Smart Contracts
- Follow Solidity style guide
- Use OpenZeppelin contracts when possible
- Add comprehensive NatSpec documentation
- Write thorough tests for all functions

### Rust (NEAR Contracts)
- Follow Rust coding conventions
- Use meaningful variable names
- Add documentation comments
- Handle errors gracefully

## 🧪 Testing Guidelines

### Frontend Tests
- Write unit tests for components
- Test user interactions
- Mock external dependencies
- Maintain good test coverage

### Backend Tests
- Test all API endpoints
- Mock database calls
- Test error scenarios
- Validate response formats

### Smart Contract Tests
- Test all public functions
- Test edge cases and error conditions
- Test access control
- Test gas optimization

## 📝 Documentation

### Code Documentation
- Add JSDoc comments for functions
- Document complex algorithms
- Explain business logic
- Keep comments up to date

### API Documentation
- Document all endpoints
- Include request/response examples
- Document error codes
- Keep OpenAPI spec updated

### User Documentation
- Update README files
- Add setup instructions
- Document configuration options
- Include troubleshooting guides

## 🔒 Security Guidelines

### Smart Contracts
- Never hardcode private keys
- Validate all inputs
- Use safe math operations
- Implement proper access controls
- Test for common vulnerabilities

### Frontend/Backend
- Validate user inputs
- Sanitize data
- Use HTTPS in production
- Implement rate limiting
- Follow OWASP guidelines

## 🚀 Pull Request Process

### Before Submitting
1. Ensure all tests pass
2. Update documentation
3. Follow coding standards
4. Test on multiple environments
5. Review your own code

### PR Description
- Describe the changes clearly
- Link related issues
- Include screenshots for UI changes
- Mention breaking changes
- Add testing instructions

### Review Process
- Address reviewer feedback
- Keep discussions constructive
- Update PR based on comments
- Request review when ready

## 🏷️ Issue Guidelines

### Bug Reports
- Use the bug report template
- Include steps to reproduce
- Provide error messages
- Include environment details
- Add screenshots if relevant

### Feature Requests
- Use the feature request template
- Describe the use case
- Explain the benefits
- Consider implementation complexity
- Discuss alternatives

## 📞 Getting Help

### Questions and Discussions
- Use GitHub Discussions
- Check existing issues
- Search documentation
- Join community channels

### Development Setup Issues
- Check the README
- Verify prerequisites
- Review environment setup
- Check for common issues

## 🎯 Areas for Contribution

### High Priority
- Bug fixes
- Security improvements
- Performance optimizations
- Test coverage improvements

### Medium Priority
- New features
- UI/UX improvements
- Documentation updates
- Code refactoring

### Low Priority
- Minor UI tweaks
- Documentation formatting
- Code style improvements
- Additional examples

## 🙏 Recognition

Contributors will be recognized in:
- GitHub contributors list
- Project documentation
- Release notes
- Community acknowledgments

## 📄 License

By contributing to this project, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to DeFi Unite Platform! 🚀 