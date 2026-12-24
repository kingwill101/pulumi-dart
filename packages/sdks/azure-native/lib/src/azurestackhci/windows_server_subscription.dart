import 'package:pulumi/pulumi.dart' as pulumi;

/// Desired state of Windows Server Subscription.
enum WindowsServerSubscription(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static WindowsServerSubscription fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown WindowsServerSubscription value: $value'),
  };
}
