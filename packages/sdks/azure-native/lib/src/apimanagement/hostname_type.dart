import 'package:pulumi/pulumi.dart' as pulumi;

/// Hostname type.
enum HostnameType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProxy("Proxy"),
  valuePortal("Portal"),
  valueManagement("Management"),
  valueScm("Scm"),
  valueDeveloperPortal("DeveloperPortal"),
  valueConfigurationApi("ConfigurationApi");

  static HostnameType fromValue(String value) => switch (value) {
    "Proxy" => .valueProxy,
    "Portal" => .valuePortal,
    "Management" => .valueManagement,
    "Scm" => .valueScm,
    "DeveloperPortal" => .valueDeveloperPortal,
    "ConfigurationApi" => .valueConfigurationApi,
    _ => throw ArgumentError('Unknown HostnameType value: $value'),
  };
}
