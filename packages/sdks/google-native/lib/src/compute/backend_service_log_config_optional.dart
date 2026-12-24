import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated in favor of optionalMode. This field can only be specified if logging is enabled for this backend service. Configures whether all, none or a subset of optional fields should be added to the reported logs. One of [INCLUDE_ALL_OPTIONAL, EXCLUDE_ALL_OPTIONAL, CUSTOM]. Default is EXCLUDE_ALL_OPTIONAL.
enum BackendServiceLogConfigOptional(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  custom("CUSTOM"),
  excludeAllOptional("EXCLUDE_ALL_OPTIONAL"),
  includeAllOptional("INCLUDE_ALL_OPTIONAL"),
  unspecifiedOptionalMode("UNSPECIFIED_OPTIONAL_MODE");

  static BackendServiceLogConfigOptional fromValue(String value) =>
      switch (value) {
        "CUSTOM" => .custom,
        "EXCLUDE_ALL_OPTIONAL" => .excludeAllOptional,
        "INCLUDE_ALL_OPTIONAL" => .includeAllOptional,
        "UNSPECIFIED_OPTIONAL_MODE" => .unspecifiedOptionalMode,
        _ => throw ArgumentError(
          'Unknown BackendServiceLogConfigOptional value: $value',
        ),
      };
}
