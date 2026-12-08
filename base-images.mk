# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := ruby
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_3.3.14-alpine := sha256:0de7723f84a4dbb502c197e3aa48da12f26b5e292e1fe39be84f83d37c9506d8
BASE_IMAGE_DIGEST_3.4.13-alpine := sha256:0660237f3c57561fc4b18f360caaa4ba00bc4dae5f1ccc23130b32c822af6ec9
BASE_IMAGE_DIGEST_4.0.10-alpine := sha256:5c1b8955c72cd09f8431591f679368b86c6a9104ba262ea8cefe1ac575d28601

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
