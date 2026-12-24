import 'package:pulumi/pulumi.dart' as pulumi;

/// The level code.
enum StatusLevelTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInfo("Info"),
  valueWarning("Warning"),
  valueError("Error");

  static StatusLevelTypes fromValue(String value) => switch (value) {
    "Info" => .valueInfo,
    "Warning" => .valueWarning,
    "Error" => .valueError,
    _ => throw ArgumentError('Unknown StatusLevelTypes value: $value'),
  };
}
