decrypt_kms() {
    aws kms decrypt --ciphertext-blob fileb://<(echo "$1" | base64 -d) --output text --query Plaintext | base64 -d
}

encrypt_kms() {
    aws kms encrypt --key-id "$1" --plaintext fileb://<(echo -n "$2") --output text --query CiphertextBlob
}

# Roles with requireMFA trust only MFA under 1h old (hiatus.ops.iam AccountMFAPrincipal)
export AWS_SESSION_TOKEN_TTL=3500s
export AWS_CHAINED_SESSION_TOKEN_TTL=3500s

# aws-vault keys live in pass (gpg); in a terminal, zsh/pinentry-auto asks here, else via macOS dialog
export AWS_VAULT_BACKEND=pass
export AWS_VAULT_PASS_PREFIX=aws-vault
if [[ -t 0 ]]; then export GPG_TTY=$(tty) PINENTRY_USER_DATA=tty; else unset GPG_TTY PINENTRY_USER_DATA; fi
