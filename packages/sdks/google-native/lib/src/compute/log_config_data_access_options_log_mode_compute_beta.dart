import 'package:pulumi/pulumi.dart' as pulumi;

/// This is deprecated and has no effect. Do not use.
enum LogConfigDataAccessOptionsLogModeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  logFailClosed("LOG_FAIL_CLOSED"),
  logModeUnspecified("LOG_MODE_UNSPECIFIED");

  static LogConfigDataAccessOptionsLogModeComputeBeta fromValue(String value) =>
      switch (value) {
        "LOG_FAIL_CLOSED" => .logFailClosed,
        "LOG_MODE_UNSPECIFIED" => .logModeUnspecified,
        _ => throw ArgumentError(
          'Unknown LogConfigDataAccessOptionsLogModeComputeBeta value: $value',
        ),
      };
}
