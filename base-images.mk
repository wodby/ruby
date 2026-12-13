# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := ruby
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_3.3.14-alpine := sha256:0de7723f84a4dbb502c197e3aa48da12f26b5e292e1fe39be84f83d37c9506d8
BASE_IMAGE_DIGEST_3.4.13-alpine := sha256:3af758c1d12f4eb19bd17502f489eadea68849810d609a4cf700ae323934b3ea
BASE_IMAGE_DIGEST_4.0.10-alpine := sha256:28e16c8699fb5e9f955b94b3da2e866235e25e56652c66c0cd409625ed235278

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
