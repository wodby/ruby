# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := ruby
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_3.3.14-alpine := sha256:218e5df19efda62fdee39a6f9b016d277a5f0c6e3e89345047ac83c88b97b203
BASE_IMAGE_DIGEST_3.4.13-alpine := sha256:6da3ea1a535eac195b4c4c34007936dda0a3c97468199c28c599e265baa195e7
BASE_IMAGE_DIGEST_4.0.10-alpine := sha256:9d3416708d4f434a62bf265a865deab75d376cc1d260c71651c9fb8708dbb2e7

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
