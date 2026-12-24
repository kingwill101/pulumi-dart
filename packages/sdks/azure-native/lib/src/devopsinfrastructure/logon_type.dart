import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how the service should be run. By default, this will be set to Service.
enum LogonType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  service("Service"),
  interactive("Interactive");

  static LogonType fromValue(String value) => switch (value) {
    "Service" => .service,
    "Interactive" => .interactive,
    _ => throw ArgumentError('Unknown LogonType value: $value'),
  };
}
