import 'package:pulumi/pulumi.dart' as pulumi;

/// Ingestion source type.
enum SourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resource("Resource");

  static SourceType fromValue(String value) => switch (value) {
    "Resource" => .resource,
    _ => throw ArgumentError('Unknown SourceType value: $value'),
  };
}
