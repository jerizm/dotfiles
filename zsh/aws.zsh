decrypt_kms() {
    aws kms decrypt --ciphertext-blob fileb://<(echo "$1" | base64 -d) --output text --query Plaintext | base64 -d
}

encrypt_kms() {
    aws kms encrypt --key-id "$1" --plaintext fileb://<(echo -n "$2") --output text --query CiphertextBlob
}

# Roles with requireMFA trust only MFA under 1h old (hiatus.ops.iam AccountMFAPrincipal)
export AWS_SESSION_TOKEN_TTL=3500s
export AWS_CHAINED_SESSION_TOKEN_TTL=3500s

# aws-vault keys live in pass (gpg); zsh/pinentry-auto picks the prompt from PINENTRY_USER_DATA
export AWS_VAULT_BACKEND=pass
export AWS_VAULT_PASS_PREFIX=aws-vault
# Start the agent with the dialog as its fallback, for callers that set nothing (no-op if it is running)
env -u GPG_TTY PINENTRY_USER_DATA=mac gpgconf --launch gpg-agent &>/dev/null &!
if [[ -t 0 ]]; then export GPG_TTY=$(tty) PINENTRY_USER_DATA=tty; else unset GPG_TTY; export PINENTRY_USER_DATA=mac; fi
