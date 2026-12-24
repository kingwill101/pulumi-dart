import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusProtoParamSpecEntryConfigInputDisplayOption(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  default_("DEFAULT"),
  stringMultiLine("STRING_MULTI_LINE"),
  numberSlider("NUMBER_SLIDER"),
  booleanToggle("BOOLEAN_TOGGLE");

  static EnterpriseCrmEventbusProtoParamSpecEntryConfigInputDisplayOption
  fromValue(String value) => switch (value) {
    "DEFAULT" => .default_,
    "STRING_MULTI_LINE" => .stringMultiLine,
    "NUMBER_SLIDER" => .numberSlider,
    "BOOLEAN_TOGGLE" => .booleanToggle,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoParamSpecEntryConfigInputDisplayOption value: $value',
    ),
  };
}
