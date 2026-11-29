#!/bin/sh
set -eu

cd "$(dirname "$0")"
export DART_POST_PROCESS_FILE="$(command -v dart) format"

openapi-generator-cli generate \
    -g dart-dio \
    -i https://api-dev.okidoki.fun/openapi/v1.json \
    -o . \
    --config config.yaml \
    --schema-mappings=SnowflakeId=SnowflakeId \
    --import-mappings=SnowflakeId=package:snowflake_id/snowflake_id.dart \
    --inline-schema-name-mappings=PasswordOptions=PasswordOptionsDto,RegisterOptions=RegisterOptionsDto \
    --enable-post-process-file

flutter pub get
dart run build_runner build --force-jit
