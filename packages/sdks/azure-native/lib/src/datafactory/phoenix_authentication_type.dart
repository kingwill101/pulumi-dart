import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication mechanism used to connect to the Phoenix server.
enum PhoenixAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anonymous("Anonymous"),
  usernameAndPassword("UsernameAndPassword"),
  windowsAzureHDInsightService("WindowsAzureHDInsightService");

  static PhoenixAuthenticationType fromValue(String value) => switch (value) {
    "Anonymous" => .anonymous,
    "UsernameAndPassword" => .usernameAndPassword,
    "WindowsAzureHDInsightService" => .windowsAzureHDInsightService,
    _ => throw ArgumentError('Unknown PhoenixAuthenticationType value: $value'),
  };
}
