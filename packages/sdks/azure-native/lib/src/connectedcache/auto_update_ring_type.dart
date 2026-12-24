import 'package:pulumi/pulumi.dart' as pulumi;

/// Auto Update Ring Type which is stable or beta as new values. slow or fast are legacy from version 2026-06-01.
enum AutoUpdateRingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  preview("Preview"),
  slow("Slow"),
  fast("Fast");

  static AutoUpdateRingType fromValue(String value) => switch (value) {
    "Preview" => .preview,
    "Slow" => .slow,
    "Fast" => .fast,
    _ => throw ArgumentError('Unknown AutoUpdateRingType value: $value'),
  };
}
