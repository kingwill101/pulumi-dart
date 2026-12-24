import 'package:pulumi/pulumi.dart' as pulumi;

/// Upstream auth type enum.
enum UpstreamAuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueManagedIdentity("ManagedIdentity");

  static UpstreamAuthType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "ManagedIdentity" => .valueManagedIdentity,
    _ => throw ArgumentError('Unknown UpstreamAuthType value: $value'),
  };
}
