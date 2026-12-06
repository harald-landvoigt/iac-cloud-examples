# Point this shell at the local AWS Emulator (https://127.0.0.1:9297).
# Usage (adjust the path to where you cloned the repo):
#   source 02-basic-setup-terraform/emulator-env.sh
# After sourcing, plain `aws ...` commands talk to the emulator, not to AWS.

export AWS_ENDPOINT_URL=https://127.0.0.1:9297   # all AWS services on one HTTPS endpoint
export AWS_REGION=us-east-1
export AWS_DEFAULT_REGION=us-east-1

# The emulator serves HTTPS with its own certificate
# (written to ~/.aws/emulator/9297/ca.pem when the emulator starts):
export AWS_CA_BUNDLE="$HOME/.aws/emulator/9297/ca.pem"

# The emulator is started with --auth off (see docker-compose.yml),
# so these dummy credentials are accepted:
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test

# Recommended by the AWS docs when working against the emulator:
export AWS_EC2_METADATA_DISABLED=true
export AWS_DISABLE_HOST_PREFIX_INJECTION=true
unset AWS_PROFILE AWS_SESSION_TOKEN
