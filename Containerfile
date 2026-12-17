FROM fedora:latest

RUN dnf copr enable -y atim/starship && \
    dnf install -y \
    aom \
    aspell \
    bat \
    fd-find \
    fzf \
    gh \
    ghostscript \
    git \
    glib \
    gnupg2 \
    gnutls \
    gopls \
    gpgme \
    graphviz \
    helm \
    hugo \
    ImageMagick \
    jq \
    kind \
    libavif \
    libevent \
    libjxl \
    LibRaw \
    libwebp-tools \
    podman \
    netpbm \
    neovim \
    nodejs \
    openconnect \
    openjpeg \
    pngquant \
    python3-cffi \
    python3-pycparser \
    procps-ng \
    pv \
    restic \
    ripgrep \
    rust \
    skopeo \
    starship \
    swiftlint \
    tmux \
    tree \
    tree-sitter-cli \
    vim-enhanced \
    wget2 \
    wimlib \
    zsh \
    && dnf clean all

RUN useradd -m -s /bin/zsh nrb

USER nrb
WORKDIR /home/nrb

RUN git clone https://github.com/nrb/dotfiles.git .dotfiles

RUN bash .dotfiles/create_links.sh
