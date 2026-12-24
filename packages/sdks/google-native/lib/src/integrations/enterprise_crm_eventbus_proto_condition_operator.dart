import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator used to evaluate the condition. Please note that an operator with an inappropriate key/value operand will result in IllegalArgumentException, e.g. CONTAINS with boolean key/value pair.
enum EnterpriseCrmEventbusProtoConditionOperator(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unset("UNSET"),
  equals("EQUALS"),
  contains("CONTAINS"),
  lessThan("LESS_THAN"),
  greaterThan("GREATER_THAN"),
  exists("EXISTS"),
  doesNotExist("DOES_NOT_EXIST"),
  isEmpty("IS_EMPTY"),
  isNotEmpty("IS_NOT_EMPTY");

  static EnterpriseCrmEventbusProtoConditionOperator fromValue(String value) =>
      switch (value) {
        "UNSET" => .unset,
        "EQUALS" => .equals,
        "CONTAINS" => .contains,
        "LESS_THAN" => .lessThan,
        "GREATER_THAN" => .greaterThan,
        "EXISTS" => .exists,
        "DOES_NOT_EXIST" => .doesNotExist,
        "IS_EMPTY" => .isEmpty,
        "IS_NOT_EMPTY" => .isNotEmpty,
        _ => throw ArgumentError(
          'Unknown EnterpriseCrmEventbusProtoConditionOperator value: $value',
        ),
      };
}
