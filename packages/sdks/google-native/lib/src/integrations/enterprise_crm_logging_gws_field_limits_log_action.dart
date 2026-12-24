import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmLoggingGwsFieldLimitsLogAction(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  logActionUnspecified("LOG_ACTION_UNSPECIFIED"),
  dontLog("DONT_LOG"),
  log("LOG");

  static EnterpriseCrmLoggingGwsFieldLimitsLogAction fromValue(String value) =>
      switch (value) {
        "LOG_ACTION_UNSPECIFIED" => .logActionUnspecified,
        "DONT_LOG" => .dontLog,
        "LOG" => .log,
        _ => throw ArgumentError(
          'Unknown EnterpriseCrmLoggingGwsFieldLimitsLogAction value: $value',
        ),
      };
}
