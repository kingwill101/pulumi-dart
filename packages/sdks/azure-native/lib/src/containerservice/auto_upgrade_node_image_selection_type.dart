import 'package:pulumi/pulumi.dart' as pulumi;

/// The node image upgrade type.
enum AutoUpgradeNodeImageSelectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  latest("Latest"),
  consistent("Consistent");

  static AutoUpgradeNodeImageSelectionType fromValue(String value) =>
      switch (value) {
        "Latest" => .latest,
        "Consistent" => .consistent,
        _ => throw ArgumentError(
          'Unknown AutoUpgradeNodeImageSelectionType value: $value',
        ),
      };
}
