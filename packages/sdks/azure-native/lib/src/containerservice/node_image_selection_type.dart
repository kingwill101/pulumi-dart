import 'package:pulumi/pulumi.dart' as pulumi;

/// The node image upgrade type.
enum NodeImageSelectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  latest("Latest"),
  consistent("Consistent"),
  custom("Custom");

  static NodeImageSelectionType fromValue(String value) => switch (value) {
    "Latest" => .latest,
    "Consistent" => .consistent,
    "Custom" => .custom,
    _ => throw ArgumentError('Unknown NodeImageSelectionType value: $value'),
  };
}
