import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication method used to access the Hive server.
enum HiveAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anonymous("Anonymous"),
  username("Username"),
  usernameAndPassword("UsernameAndPassword"),
  windowsAzureHDInsightService("WindowsAzureHDInsightService");

  static HiveAuthenticationType fromValue(String value) => switch (value) {
    "Anonymous" => .anonymous,
    "Username" => .username,
    "UsernameAndPassword" => .usernameAndPassword,
    "WindowsAzureHDInsightService" => .windowsAzureHDInsightService,
    _ => throw ArgumentError('Unknown HiveAuthenticationType value: $value'),
  };
}
