#!/bin/bash
set -e
AZCOPY_PATH=$(which azcopy)
IDENTITY_CLIENT_ID="YOUR_MI_CLIENT_ID"
SOURCE_DIR="../../src/backend"
DEST_URL="https://<yourstorage>.blob.core.windows.net/azcopy"

$AZCOPY_PATH login --identity --identity-client-id "$IDENTITY_CLIENT_ID"
$AZCOPY_PATH copy "$SOURCE_DIR" "$DEST_URL" --recursive --overwrite=ifSourceNewer
$AZCOPY_PATH logout
