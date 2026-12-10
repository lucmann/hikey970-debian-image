# Add rustup's cargo bin directory to PATH for all login users.

case ":${PATH}:" in
    *:"${HOME}/.cargo/bin":*) ;;
    *) PATH="${HOME}/.cargo/bin:${PATH}" ;;
esac

export PATH
