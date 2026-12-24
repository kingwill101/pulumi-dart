import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how each object's `timeCreated` metadata is preserved for transfers between Google Cloud Storage buckets. If unspecified, the default behavior is the same as TIME_CREATED_SKIP.
enum MetadataOptionsTimeCreated(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  timeCreatedUnspecified("TIME_CREATED_UNSPECIFIED"),
  timeCreatedSkip("TIME_CREATED_SKIP"),
  timeCreatedPreserveAsCustomTime("TIME_CREATED_PRESERVE_AS_CUSTOM_TIME");

  static MetadataOptionsTimeCreated fromValue(String value) => switch (value) {
    "TIME_CREATED_UNSPECIFIED" => .timeCreatedUnspecified,
    "TIME_CREATED_SKIP" => .timeCreatedSkip,
    "TIME_CREATED_PRESERVE_AS_CUSTOM_TIME" => .timeCreatedPreserveAsCustomTime,
    _ => throw ArgumentError(
      'Unknown MetadataOptionsTimeCreated value: $value',
    ),
  };
}
