import 'package:pulumi/pulumi.dart' as pulumi;

/// CrossSubscriptionRestore state
enum CrossSubscriptionRestoreState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valuePermanentlyDisabled("PermanentlyDisabled"),
  valueEnabled("Enabled");

  static CrossSubscriptionRestoreState fromValue(String value) =>
      switch (value) {
        "Disabled" => .valueDisabled,
        "PermanentlyDisabled" => .valuePermanentlyDisabled,
        "Enabled" => .valueEnabled,
        _ => throw ArgumentError(
          'Unknown CrossSubscriptionRestoreState value: $value',
        ),
      };
}
