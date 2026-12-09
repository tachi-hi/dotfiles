# dotfiles

A clean and modular dotfiles configuration for bash and zsh shells.

## Features

- **Modular design**: Common functionality shared between bash and zsh
- **Safe deployment**: Automatic backup of existing files
- **Duplicate prevention**: Intelligent handling of existing configurations
- **Cross-platform**: Works on both macOS and Linux

## Structure

```
dotfiles/
├── shell/
│   └── common.sh          # Shared shell configuration
├── .bashrc               # Bash-specific configuration
├── .zshrc                # Zsh-specific configuration
├── .matplotlib/matplotlibrc # Matplotlib configuration
├── deploy.sh             # Deployment script
└── README.md
```

## Installation

1. Clone this repository to your home directory:
   ```bash
   cd ~
   git clone <your-repo-url> dotfiles
   ```

2. Run the deployment script:
   ```bash
   cd dotfiles
   ./deploy.sh
   ```

The script will:
- Create symbolic links for shell configuration files
- Link matplotlib configuration to ~/.matplotlib/
- Backup existing files automatically
- Skip files that are already correctly configured

## What's Included

### Common Features (bash & zsh)
- PATH deduplication and management
- Homebrew path configuration
- Enhanced color support for `ls` and `diff` commands (cross-platform)
- GNU coreutils integration on macOS (if installed)
- fzf integration and interactive helper functions

### Shell-Specific Features
- **Bash**: Custom colored prompt
- **Zsh**: Colored prompt with UTF-8 locale settings, enhanced completion colors

### Additional Features
- **Matplotlib**: Configuration for Python plotting library
- **.editorconfig**: `~/.editorconfig` として擬似グローバル配置される EditorConfig。プロジェクト側に `.editorconfig` が無い場合のフォールバックとして機能する（プロジェクトに `root=true` があればそちらが優先）

## Customization

To add new common functionality, edit `shell/common.sh`.
For shell-specific settings, edit `.bashrc` or `.zshrc` respectively.

## メンテナンス方針

- 日常操作の手間を減らす。`rm`・`cp`・`mv` は標準動作を使い、確認が必要なときだけ `-i` を指定する。
- グローバルの `core.hooksPath` は設定せず、各リポジトリ固有のフックを優先する。whitespace の確認が必要なときは `git diff --check`（ステージ済みの変更は `git diff --cached --check`）を使う。
- `git diff` は Git 標準の表示を使い、外部の差分ビューアを自動適用しない。既存のターミナルで delta が有効な場合は `unset GIT_PAGER` で解除する。
- コマンドは正式名で使う。シェル・Git の省略エイリアスは設けず、色付けなど表示を調整する設定を維持する。
- 共通設定は `shell/common.sh`、シェル固有の設定は `.bashrc` / `.zshrc` に置く。
- シェル起動を軽く保つ。ツールのインストール・更新はセットアップ時にまとめ、起動時は利用可能なツールの初期化に絞ることを目指す。
- PATH は存在するディレクトリを追加し、設定を再読み込みしても重複が増えない形に整える。
- 変更は目的ごとに小さく分け、Bash / Zsh の構文と変更箇所の動作を確認する。配備処理は一時ディレクトリで検証してから適用する。

シェル設定はシンボリックリンクで参照されるため、編集後は新しいターミナルで反映される。
`rm`・`cp`・`mv` の変更を既存のターミナルに反映するには、定義済みの alias を `unalias rm cp mv` で解除する（未定義の名前はエラー表示になる）。
設定の再読み込みだけでは、以前に定義された alias は消えない。

## Safety Features

- Automatic backup of existing files
- Duplicate detection to prevent redundant configurations
- Symlink verification to avoid conflicts
- Detailed logging of all operations

## Removed Legacy Features

This refactored version removes:
- CUDA-related configurations (outdated)
- Automatic virtual environment activation
- Redundant PATH additions
- Commented-out legacy code
