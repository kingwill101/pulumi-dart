import 'package:pulumi/pulumi.dart' as pulumi;

/// LogType enum
enum LogType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  api("api"),
  audit("audit"),
  authenticator("authenticator"),
  controllerManager("controllerManager"),
  scheduler("scheduler");

  static LogType fromValue(String value) => switch (value) {
    "api" => .api,
    "audit" => .audit,
    "authenticator" => .authenticator,
    "controllerManager" => .controllerManager,
    "scheduler" => .scheduler,
    _ => throw ArgumentError('Unknown LogType value: $value'),
  };
}
