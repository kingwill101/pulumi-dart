import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum SSEType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("none"),
  sseEbs("sse-ebs"),
  sseKms("sse-kms");

  static SSEType fromValue(String value) => switch (value) {
    "none" => .none,
    "sse-ebs" => .sseEbs,
    "sse-kms" => .sseKms,
    _ => throw ArgumentError('Unknown SSEType value: $value'),
  };
}
