import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListFilterType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  defaultInclusive("DEFAULT_INCLUSIVE"),
  exclusive("EXCLUSIVE");

  static EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListFilterType
  fromValue(String value) => switch (value) {
    "DEFAULT_INCLUSIVE" => .defaultInclusive,
    "EXCLUSIVE" => .exclusive,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListFilterType value: $value',
    ),
  };
}
