import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusProtoLogSettingsSeedScope(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  seedScopeUnspecified("SEED_SCOPE_UNSPECIFIED"),
  eventName("EVENT_NAME"),
  timePeriod("TIME_PERIOD"),
  paramName("PARAM_NAME");

  static EnterpriseCrmEventbusProtoLogSettingsSeedScope fromValue(
    String value,
  ) => switch (value) {
    "SEED_SCOPE_UNSPECIFIED" => .seedScopeUnspecified,
    "EVENT_NAME" => .eventName,
    "TIME_PERIOD" => .timePeriod,
    "PARAM_NAME" => .paramName,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoLogSettingsSeedScope value: $value',
    ),
  };
}
