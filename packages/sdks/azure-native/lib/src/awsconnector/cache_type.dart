import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum CacheType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lOCAL("LOCAL"),
  nOCACHE("NO_CACHE"),
  s3("S3");

  static CacheType fromValue(String value) => switch (value) {
    "LOCAL" => .lOCAL,
    "NO_CACHE" => .nOCACHE,
    "S3" => .s3,
    _ => throw ArgumentError('Unknown CacheType value: $value'),
  };
}
