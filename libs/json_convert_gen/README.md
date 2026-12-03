# json_convert_gen

The merge builder generates a registry for classes annotated with
`@JsonSerializable`. To register additional public classes, configure the
builder in the consuming package's `build.yaml`:

```yaml
targets:
  $default:
    builders:
      json_convert_gen:json_merge:
        options:
          additional_types:
            - "package:snowflake_id/snowflake_id.dart:SnowflakeId"
```

Each entry names a package library and a class it exports, separated by a
colon. The consuming package must depend on that package. Each class must have
a public `fromJson` constructor accepting one positional JSON value. Unlike
automatically discovered classes, additional types receive the value unchanged,
so they may deserialize strings, numbers, or maps. Both `fromJson<T>` and
`tryFromJson<T>` support these values.
