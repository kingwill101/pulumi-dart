import 'package:pulumi/pulumi.dart' as pulumi;

enum CrossSubscriptionRestoreState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valuePermanentlyDisabled("PermanentlyDisabled");

  static CrossSubscriptionRestoreState fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        "PermanentlyDisabled" => .valuePermanentlyDisabled,
        _ => throw ArgumentError(
          'Unknown CrossSubscriptionRestoreState value: $value',
        ),
      };
}
