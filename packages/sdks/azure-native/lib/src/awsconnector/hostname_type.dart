import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum HostnameType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipName("ip-name"),
  resourceName("resource-name");

  static HostnameType fromValue(String value) => switch (value) {
    "ip-name" => .ipName,
    "resource-name" => .resourceName,
    _ => throw ArgumentError('Unknown HostnameType value: $value'),
  };
}
