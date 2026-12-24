import 'package:pulumi/pulumi.dart' as pulumi;

/// Where logs should be saved.
enum LogsPolicyDestination(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  destinationUnspecified("DESTINATION_UNSPECIFIED"),
  cloudLogging("CLOUD_LOGGING"),
  path("PATH");

  static LogsPolicyDestination fromValue(String value) => switch (value) {
    "DESTINATION_UNSPECIFIED" => .destinationUnspecified,
    "CLOUD_LOGGING" => .cloudLogging,
    "PATH" => .path,
    _ => throw ArgumentError('Unknown LogsPolicyDestination value: $value'),
  };
}
