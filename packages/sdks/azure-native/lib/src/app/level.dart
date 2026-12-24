import 'package:pulumi/pulumi.dart' as pulumi;

/// The specified logger's log level.
enum Level(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOff("off"),
  valueError("error"),
  valueInfo("info"),
  valueDebug("debug"),
  valueTrace("trace"),
  valueWarn("warn");

  static Level fromValue(String value) => switch (value) {
    "off" => .valueOff,
    "error" => .valueError,
    "info" => .valueInfo,
    "debug" => .valueDebug,
    "trace" => .valueTrace,
    "warn" => .valueWarn,
    _ => throw ArgumentError('Unknown Level value: $value'),
  };
}
