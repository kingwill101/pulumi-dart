import 'package:pulumi/pulumi.dart' as pulumi;

enum DataAccessOptionsLogMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  logModeUnspecified("LOG_MODE_UNSPECIFIED"),
  logFailClosed("LOG_FAIL_CLOSED");

  static DataAccessOptionsLogMode fromValue(String value) => switch (value) {
    "LOG_MODE_UNSPECIFIED" => .logModeUnspecified,
    "LOG_FAIL_CLOSED" => .logFailClosed,
    _ => throw ArgumentError('Unknown DataAccessOptionsLogMode value: $value'),
  };
}
