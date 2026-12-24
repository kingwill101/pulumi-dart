import 'package:pulumi/pulumi.dart' as pulumi;

/// Network status for the sessions.
enum SessionNetworkStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEgressEnabled("EgressEnabled"),
  valueEgressDisabled("EgressDisabled");

  static SessionNetworkStatus fromValue(String value) => switch (value) {
    "EgressEnabled" => .valueEgressEnabled,
    "EgressDisabled" => .valueEgressDisabled,
    _ => throw ArgumentError('Unknown SessionNetworkStatus value: $value'),
  };
}
