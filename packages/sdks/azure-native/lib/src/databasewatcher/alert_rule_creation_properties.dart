import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties with which the alert rule resource was created.
enum AlertRuleCreationProperties(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  createdWithActionGroup("CreatedWithActionGroup"),
  none("None");

  static AlertRuleCreationProperties fromValue(String value) => switch (value) {
    "CreatedWithActionGroup" => .createdWithActionGroup,
    "None" => .none,
    _ => throw ArgumentError(
      'Unknown AlertRuleCreationProperties value: $value',
    ),
  };
}
