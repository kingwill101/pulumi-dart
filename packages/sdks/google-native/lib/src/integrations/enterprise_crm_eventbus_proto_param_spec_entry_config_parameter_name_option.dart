import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusProtoParamSpecEntryConfigParameterNameOption(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  defaultNotParameterName("DEFAULT_NOT_PARAMETER_NAME"),
  isParameterName("IS_PARAMETER_NAME"),
  keyIsParameterName("KEY_IS_PARAMETER_NAME"),
  valueIsParameterName("VALUE_IS_PARAMETER_NAME");

  static EnterpriseCrmEventbusProtoParamSpecEntryConfigParameterNameOption
  fromValue(String value) => switch (value) {
    "DEFAULT_NOT_PARAMETER_NAME" => .defaultNotParameterName,
    "IS_PARAMETER_NAME" => .isParameterName,
    "KEY_IS_PARAMETER_NAME" => .keyIsParameterName,
    "VALUE_IS_PARAMETER_NAME" => .valueIsParameterName,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoParamSpecEntryConfigParameterNameOption value: $value',
    ),
  };
}
