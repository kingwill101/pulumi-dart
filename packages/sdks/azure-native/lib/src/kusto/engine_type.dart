import 'package:pulumi/pulumi.dart' as pulumi;

/// The engine type
enum EngineType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueV2("V2"),
  valueV3("V3");

  static EngineType fromValue(String value) => switch (value) {
    "V2" => .valueV2,
    "V3" => .valueV3,
    _ => throw ArgumentError('Unknown EngineType value: $value'),
  };
}
