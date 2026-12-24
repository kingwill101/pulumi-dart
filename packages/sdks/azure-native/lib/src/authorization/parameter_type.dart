import 'package:pulumi/pulumi.dart' as pulumi;

/// The data type of the parameter.
enum ParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueString("String"),
  valueArray("Array"),
  valueObject("Object"),
  valueBoolean("Boolean"),
  valueInteger("Integer"),
  valueFloat("Float"),
  valueDateTime("DateTime");

  static ParameterType fromValue(String value) => switch (value) {
    "String" => .valueString,
    "Array" => .valueArray,
    "Object" => .valueObject,
    "Boolean" => .valueBoolean,
    "Integer" => .valueInteger,
    "Float" => .valueFloat,
    "DateTime" => .valueDateTime,
    _ => throw ArgumentError('Unknown ParameterType value: $value'),
  };
}
