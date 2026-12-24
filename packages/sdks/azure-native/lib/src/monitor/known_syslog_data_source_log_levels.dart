import 'package:pulumi/pulumi.dart' as pulumi;

enum KnownSyslogDataSourceLogLevels(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDebug("Debug"),
  valueInfo("Info"),
  valueNotice("Notice"),
  valueWarning("Warning"),
  valueError("Error"),
  valueCritical("Critical"),
  valueAlert("Alert"),
  valueEmergency("Emergency"),
  value("*");

  static KnownSyslogDataSourceLogLevels fromValue(String value) =>
      switch (value) {
        "Debug" => .valueDebug,
        "Info" => .valueInfo,
        "Notice" => .valueNotice,
        "Warning" => .valueWarning,
        "Error" => .valueError,
        "Critical" => .valueCritical,
        "Alert" => .valueAlert,
        "Emergency" => .valueEmergency,
        "*" => .value,
        _ => throw ArgumentError(
          'Unknown KnownSyslogDataSourceLogLevels value: $value',
        ),
      };
}
