# Contributing to Nexus Linux

Thank you for your interest in contributing to Nexus Linux! 🎉

## How to Contribute

### Reporting Issues

- Use [GitHub Issues](https://github.com/Edrim2/Nexus-Linux/issues) to report bugs
- Include as much detail as possible (hardware, steps to reproduce, logs)
- Use the issue templates when available

### Submitting Changes

1. **Fork** the repository
2. Create a **feature branch**: `git checkout -b feature/my-change`
3. Make your changes
4. Run the checker: `bash scripts/check.sh`
5. Commit with a clear message
6. Push to your fork
7. Open a **Pull Request**

### Code Style

- Shell scripts: use `#!/usr/bin/env bash` and `set -Eeuo pipefail`
- Configuration files: use clear comments
- Keep changes focused and minimal

### What We Need Help With

- 🎨 **Artwork**: Logo, wallpaper, icons, Plymouth theme
- 🌐 **Translations**: Portuguese, Spanish, English, etc.
- 📝 **Documentation**: Installation guides, tutorials, wiki
- 🧪 **Testing**: Hardware compatibility reports
- 🔧 **Development**: Scripts, hooks, configuration
- 🐛 **Bug fixes**: Any issue labeled "bug"

### Commit Message Format

```
type: short description

Longer description if needed.
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

### Review Process

- All PRs are reviewed before merging
- CI checks must pass
- At least one approval required

## Community

- GitHub Issues: Bug reports and feature requests
- Discord: (coming soon)

## License

By contributing, you agree that your contributions will be licensed under the GNU General Public License v3.0.
