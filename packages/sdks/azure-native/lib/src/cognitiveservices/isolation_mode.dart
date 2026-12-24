import 'package:pulumi/pulumi.dart' as pulumi;

/// Isolation mode for the managed network of a cognitive services account.
enum IsolationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  allowInternetOutbound("AllowInternetOutbound"),
  allowOnlyApprovedOutbound("AllowOnlyApprovedOutbound");

  static IsolationMode fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "AllowInternetOutbound" => .allowInternetOutbound,
    "AllowOnlyApprovedOutbound" => .allowOnlyApprovedOutbound,
    _ => throw ArgumentError('Unknown IsolationMode value: $value'),
  };
}
