import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets the group type for the assessment.
enum GroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueImport("Import");

  static GroupType fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "Import" => .valueImport,
    _ => throw ArgumentError('Unknown GroupType value: $value'),
  };
}
