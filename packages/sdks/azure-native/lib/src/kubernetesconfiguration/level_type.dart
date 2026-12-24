import 'package:pulumi/pulumi.dart' as pulumi;

/// Level of the status.
enum LevelType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueError("Error"),
  valueWarning("Warning"),
  valueInformation("Information");

  static LevelType fromValue(String value) => switch (value) {
    "Error" => .valueError,
    "Warning" => .valueWarning,
    "Information" => .valueInformation,
    _ => throw ArgumentError('Unknown LevelType value: $value'),
  };
}
