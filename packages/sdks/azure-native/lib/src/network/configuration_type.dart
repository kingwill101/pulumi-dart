import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration Deployment Type.
enum ConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSecurityAdmin("SecurityAdmin"),
  valueConnectivity("Connectivity"),
  valueSecurityUser("SecurityUser"),
  valueRouting("Routing");

  static ConfigurationType fromValue(String value) => switch (value) {
    "SecurityAdmin" => .valueSecurityAdmin,
    "Connectivity" => .valueConnectivity,
    "SecurityUser" => .valueSecurityUser,
    "Routing" => .valueRouting,
    _ => throw ArgumentError('Unknown ConfigurationType value: $value'),
  };
}
