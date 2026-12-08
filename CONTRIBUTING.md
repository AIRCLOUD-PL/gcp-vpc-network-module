# Contributing to GCP Modules Validation

## 🤝 Welcome Contributors!

Thank you for your interest in contributing to our enterprise-grade GCP Terraform modules! This guide will help you get started.

## 📋 Prerequisites

- **Terraform**: >= 1.5.0
- **Go**: >= 1.22
- **gcloud CLI**: Latest version
- **Git**: Latest version
- **Valid GCP project** with appropriate permissions

## 🏗️ Development Environment Setup

### 1. Clone the Repository
```bash
git clone https://github.com/AIRCLOUD-PL/gcp-vpc-network-module.git
cd gcp-vpc-network-module
```

### 2. Set Up GCP Credentials
```bash
# Method 1: gcloud CLI
gcloud auth login
gcloud auth application-default login
gcloud config set project your-project-id

# Method 2: Environment Variables
export GOOGLE_PROJECT="your-project-id"
export GOOGLE_APPLICATION_CREDENTIALS="/path/to/service-account-key.json"
```

### 3. Test Environment
```bash
# Test a specific module
cd modules/gcp-vpc-network-module/test
go mod tidy
go test -v -timeout 30m
```

## 📝 Contribution Workflow

### 1. Create Feature Branch
```bash
git checkout -b feature/your-feature-name
```

### 2. Make Changes
- Follow our coding standards
- Add tests for new functionality
- Update documentation

### 3. Run Tests Locally
```bash
# Test specific module
cd modules/your-module/test
go test -v

# Validate Terraform
cd modules/your-module
terraform init -backend=false
terraform validate
```

### 4. Submit Pull Request
- Fill out PR template completely
- Ensure all checks pass
- Request review from appropriate team

## 🎯 Types of Contributions

### 🐛 Bug Fixes
- Fix security vulnerabilities
- Resolve Terraform validation issues
- Improve test reliability

### ✨ New Features
- Add new GCP modules
- Enhance existing modules
- Improve security compliance

### 📚 Documentation
- Update README files
- Improve code comments
- Add usage examples

### 🧪 Testing
- Add test coverage
- Improve test reliability
- Add security tests

## 📐 Coding Standards

### Terraform Code
```hcl
# Use descriptive resource names
resource "google_compute_subnetwork" "this" {
  name          = var.subnet_name
  network       = google_compute_network.this.id
  region        = var.region
  ip_cidr_range = var.ip_cidr_range

  # Always include security configurations
  private_ip_google_access = true

  tags = merge(local.default_tags, var.tags)
}
```

### Go Test Code
```go
func TestGCPModule(t *testing.T) {
    t.Parallel()

    // Setup test configuration
    config := TestConfig{
        ProjectID: os.Getenv("GOOGLE_PROJECT"),
        // ... other config
    }

    // Skip if credentials not available
    if config.ProjectID == "" {
        t.Skip("Skipping test - GCP credentials not configured")
    }

    // Test implementation
    // ...
}
```

## 🔒 Security Guidelines

### Security Requirements
- ✅ All services must use private connectivity where possible (Private Google Access, Private Service Connect)
- ✅ Enable encryption at rest and in transit
- ✅ Implement IAM and least privilege access
- ✅ Add logging and monitoring (VPC Flow Logs, Cloud Audit Logs)
- ✅ Follow Google Cloud security best practices

### Security Testing
- All modules must pass security compliance tests
- Regular vulnerability scanning required
- Security audit before major releases

## 📊 Module Structure

Each module must follow this structure:
```
modules/gcp-example-module/
├── main.tf              # Main resources
├── variables.tf         # Input variables
├── outputs.tf          # Output values
├── versions.tf         # Provider versions
├── README.md           # Module documentation
├── SECURITY.md         # Security considerations
├── examples/           
│   └── basic/          # Usage examples
├── test/              
│   ├── go.mod         # Go module definition
│   └── *_test.go      # Terratest files
└── .github/workflows/ # CI/CD pipeline
```

## 🧪 Testing Requirements

### Unit Tests
- Test all module functionality
- Validate security configurations
- Check compliance requirements

### Integration Tests
- Multi-environment testing
- Cross-module compatibility
- End-to-end scenarios

### Security Tests
- IAM validation
- Network security verification
- Encryption compliance

## 📋 Pull Request Checklist

Before submitting your PR, ensure:

- [ ] **Code Quality**
  - [ ] Terraform code validates successfully
  - [ ] Go code builds without errors
  - [ ] All tests pass locally
  - [ ] Code follows style guidelines

- [ ] **Documentation**
  - [ ] README updated (if applicable)
  - [ ] Code comments added
  - [ ] Examples provided
  - [ ] CHANGELOG updated

- [ ] **Security**
  - [ ] Security review completed
  - [ ] No secrets in code
  - [ ] Compliance requirements met
  - [ ] Security tests added

- [ ] **Testing**
  - [ ] New tests for new functionality
  - [ ] Existing tests still pass
  - [ ] Test coverage maintained
  - [ ] Integration tests updated

## 🎖️ Recognition

Contributors will be recognized in:
- Release notes
- Repository contributors section  
- Annual contributor appreciation
- Technical blog posts (with permission)

## 📞 Getting Help

### Communication Channels
- **GitHub Issues**: Bug reports and feature requests
- **GitHub Discussions**: General questions and ideas
- **Slack**: `#gcp-modules` channel (internal)
- **Email**: gcp-modules@aircloud.pl

### Code Review Process
1. **Automated Checks**: CI/CD pipeline runs automatically
2. **Peer Review**: At least 2 approvals required
3. **Security Review**: Security team review for sensitive changes
4. **Maintainer Approval**: Final approval from module maintainers

## 🏆 Contributor Levels

### 🌟 Contributor
- Submit PRs and issues
- Participate in discussions
- Help with documentation

### 🚀 Regular Contributor  
- Consistent contributions
- Help review other PRs
- Mentor new contributors

### 👑 Maintainer
- Module ownership
- Release management
- Strategic planning

## 📜 Code of Conduct

We follow the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md). Please read and follow these guidelines to ensure a welcoming environment for all contributors.

## 📄 License

By contributing, you agree that your contributions will be licensed under the same license as this project.

---

**Happy Contributing!** 🎉

For questions or assistance, don't hesitate to reach out to our maintainers or open an issue.
