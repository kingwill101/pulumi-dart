import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmLoggingGwsFieldLimitsLogTypeItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  logTypeUnspecified("LOG_TYPE_UNSPECIFIED"),
  gws("GWS"),
  gts("GTS"),
  all("ALL");

  static EnterpriseCrmLoggingGwsFieldLimitsLogTypeItem fromValue(
    String value,
  ) => switch (value) {
    "LOG_TYPE_UNSPECIFIED" => .logTypeUnspecified,
    "GWS" => .gws,
    "GTS" => .gts,
    "ALL" => .all,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmLoggingGwsFieldLimitsLogTypeItem value: $value',
    ),
  };
}
