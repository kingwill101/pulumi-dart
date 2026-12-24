import 'package:pulumi/pulumi.dart' as pulumi;

enum DataAccessOptionsLogModeGameservicesV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  logModeUnspecified("LOG_MODE_UNSPECIFIED"),
  logFailClosed("LOG_FAIL_CLOSED");

  static DataAccessOptionsLogModeGameservicesV1beta fromValue(String value) =>
      switch (value) {
        "LOG_MODE_UNSPECIFIED" => .logModeUnspecified,
        "LOG_FAIL_CLOSED" => .logFailClosed,
        _ => throw ArgumentError(
          'Unknown DataAccessOptionsLogModeGameservicesV1beta value: $value',
        ),
      };
}
