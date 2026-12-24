import 'package:pulumi/pulumi.dart' as pulumi;

/// Update Cycle Type
enum CycleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  preview("Preview"),
  slow("Slow"),
  fast("Fast");

  static CycleType fromValue(String value) => switch (value) {
    "Preview" => .preview,
    "Slow" => .slow,
    "Fast" => .fast,
    _ => throw ArgumentError('Unknown CycleType value: $value'),
  };
}
