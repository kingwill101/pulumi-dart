import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Controls the amount of detail to include as part of the audit logs.
enum AccessDeterminationLogConfigLogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  logLevelUnspecified("LOG_LEVEL_UNSPECIFIED"),
  disabled("DISABLED"),
  minimum("MINIMUM"),
  verbose("VERBOSE");

  static AccessDeterminationLogConfigLogLevel fromValue(String value) =>
      switch (value) {
        "LOG_LEVEL_UNSPECIFIED" => .logLevelUnspecified,
        "DISABLED" => .disabled,
        "MINIMUM" => .minimum,
        "VERBOSE" => .verbose,
        _ => throw ArgumentError(
          'Unknown AccessDeterminationLogConfigLogLevel value: $value',
        ),
      };
}
