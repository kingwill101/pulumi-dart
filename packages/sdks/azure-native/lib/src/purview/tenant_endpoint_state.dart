import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the state of tenant endpoint.
enum TenantEndpointState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  disabled("Disabled"),
  enabled("Enabled");

  static TenantEndpointState fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown TenantEndpointState value: $value'),
  };
}
