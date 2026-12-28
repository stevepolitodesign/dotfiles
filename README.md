# Steve Polito's dotfiles

Terminal: Ghostty. Editor: LazyVim.

## Setup

### 1. Install Xcode Command Line Tools, then [Homebrew][homebrew]

```
xcode-select --install
```

Wait for that to finish, then:

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 2. Install the dependencies

```
brew install neovim ripgrep gh git-crypt mise
brew install --cask ghostty
```

### 3. Check out the dotfiles

The following is extracted from [this article][].

1. Prior to the installation make sure you have committed the alias to `.zshrc`

    ```
    alias config='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
    ```

2. And that your source repository ignores the folder where you'll clone it, so
   that you don't create weird recursion problems:

    ```
    echo ".dotfiles" >> .gitignore
    ```

3. Now clone your dotfiles into a [bare repository][] in `.dotfiles` in your `$HOME`:

    ```
    git clone --bare  https://github.com/stevepolitodesign/dotfiles.git $HOME/.dotfiles
    ```

4. Define the alias in the current shell scope:

    ```
    alias config='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
    ```

5. Checkout the actual content from the bare repository to your `$HOME`:

    ```
    config checkout
    ```

6. Set the flag `showUntrackedFiles` to `no` on this specific (local) repository:

    ```
    config config --local status.showUntrackedFiles no
    ```

From now on you can now type `config` commands to add and update your dotfiles:

```
config status
config add .zshrc
config commit -m "Update zshrc"
config add .gitconfig
config commit -m "Update gitconfig"
config push
```

If you run into the following error, follow these steps:

```
Username for 'https://github.com': <username>
Password for 'https://stevepolito@hey.com@github.com': <password>
remote: Support for password authentication was removed on August 13, 2021.
remote: Please see https://docs.github.com/get-started/getting-started-with-git/about-remote-repositories#cloning-with-https-urls for information on currently recommended modes of authentication.
fatal: Authentication failed for 'https://github.com/stevepolitodesign/dotfiles.git/'
```

1. Create a [Personal access token (classic)][token].
2. When prompted for credentials, enter your username and token.
3. You'll likely need to [add the SSH key to the ssh-agent][ssh-agent]

### 4. Use [Ghostty][ghostty] as the terminal

Its theme comes from `.config/ghostty/config`, so there's nothing to import.

### 5. Install Ruby and Node with [mise][mise]

```
mise use -g ruby@latest
mise use -g node@latest
mise settings add idiomatic_version_file_enable_tools ruby
```

The last command makes mise read `.ruby-version` files.

Projects that use yarn without pinning it need `npm install -g yarn`.

### 6. Install [LazyVim][lazyvim]

```
git clone https://github.com/LazyVim/starter ~/.config/nvim
rm -rf ~/.config/nvim/.git
```

### 7. Map <kbd>CAPS</kbd> to <kbd>ESC</kbd>

[this article]: https://www.atlassian.com/git/tutorials/dotfiles
[bare repository]: https://git-scm.com/book/en/v2/Git-on-the-Server-Getting-Git-on-a-Server.html#_getting_git_on_a_server
[homebrew]: https://brew.sh
[token]: https://github.com/settings/tokens
[ssh-agent]: https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent#adding-your-ssh-key-to-the-ssh-agent
[ghostty]: https://ghostty.org
[mise]: https://mise.jdx.dev
[lazyvim]: https://www.lazyvim.org/installation
