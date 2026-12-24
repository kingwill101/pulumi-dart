import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum FieldLogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aLL("ALL"),
  eRROR("ERROR"),
  nONE("NONE");

  static FieldLogLevel fromValue(String value) => switch (value) {
    "ALL" => .aLL,
    "ERROR" => .eRROR,
    "NONE" => .nONE,
    _ => throw ArgumentError('Unknown FieldLogLevel value: $value'),
  };
}
