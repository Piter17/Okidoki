# Snowflake IDs

`SnowflakeId` reads JSON strings and safe integers and serializes IDs as
strings. Configure the backend to send strings to avoid precision loss on web.

The API client generator maps `#/components/schemas/SnowflakeId` to this class.
Each ID that should use it must reference that schema in the backend's OpenAPI
definition. Regenerate the API client with `libs/api_bindings/api_gen.sh`.
