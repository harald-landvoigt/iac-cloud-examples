# Dockerfile for AWS Emulator — the official recipe from the AWS docs:
# https://docs.aws.amazon.com/emulator/latest/userguide/getting-started-docker.html
# AWS does not publish a prebuilt image; you build it from the official Linux package.
FROM public.ecr.aws/amazonlinux/amazonlinux:2023-minimal
ADD https://downloads.aws.com/aws-emulator/packages/aws-emulator/LTS/latest/aws-emulator-x86_64.rpm /tmp/aws-emulator.rpm
RUN rpm -i /tmp/aws-emulator.rpm && rm /tmp/aws-emulator.rpm \
 && mkdir -p /home/emulator && chown 1000 /home/emulator
USER 1000
ENV HOME=/home/emulator EMULATOR_BIND_ADDRESS=0.0.0.0
ENTRYPOINT ["aws-emulator"]

# Note: on Apple Silicon / Arm, replace aws-emulator-x86_64.rpm above with
# aws-emulator-aarch64.rpm
