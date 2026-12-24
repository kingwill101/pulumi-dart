import 'package:pulumi/pulumi.dart' as pulumi;

/// Source type of Discovery Source resource.
enum SourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  offAzure("OffAzure");

  static SourceType fromValue(String value) => switch (value) {
    "OffAzure" => .offAzure,
    _ => throw ArgumentError('Unknown SourceType value: $value'),
  };
}
