# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := ruby
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_3.3.14-alpine := sha256:ecc84561df626b2053aa44529fd85489e516401eb55d0f3b972bfbd61ad62571
BASE_IMAGE_DIGEST_3.4.13-alpine := sha256:5b2b45b948109bda4e31dc35fa90a483baaa466bb8074641cab12fcdf5d22176
BASE_IMAGE_DIGEST_4.0.10-alpine := sha256:579f688444f89d9cbe8614d14b07d30fa08b442a80558fe17d1a9e350966b525

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
