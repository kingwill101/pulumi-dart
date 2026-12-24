import 'package:pulumi/pulumi.dart' as pulumi;

/// This field can only be specified if logging is enabled for this backend service. Configures whether all, none or a subset of optional fields should be added to the reported logs. One of [INCLUDE_ALL_OPTIONAL, EXCLUDE_ALL_OPTIONAL, CUSTOM]. Default is EXCLUDE_ALL_OPTIONAL.
enum BackendServiceLogConfigOptionalMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  custom("CUSTOM"),
  excludeAllOptional("EXCLUDE_ALL_OPTIONAL"),
  includeAllOptional("INCLUDE_ALL_OPTIONAL"),
  unspecifiedOptionalMode("UNSPECIFIED_OPTIONAL_MODE");

  static BackendServiceLogConfigOptionalMode fromValue(String value) =>
      switch (value) {
        "CUSTOM" => .custom,
        "EXCLUDE_ALL_OPTIONAL" => .excludeAllOptional,
        "INCLUDE_ALL_OPTIONAL" => .includeAllOptional,
        "UNSPECIFIED_OPTIONAL_MODE" => .unspecifiedOptionalMode,
        _ => throw ArgumentError(
          'Unknown BackendServiceLogConfigOptionalMode value: $value',
        ),
      };
}
