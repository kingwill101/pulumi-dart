import 'package:pulumi/pulumi.dart' as pulumi;

/// Global Parameter type.
enum GlobalParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  object_("Object"),
  string_("String"),
  int_("Int"),
  float("Float"),
  bool_("Bool"),
  array("Array");

  static GlobalParameterType fromValue(String value) => switch (value) {
    "Object" => .object_,
    "String" => .string_,
    "Int" => .int_,
    "Float" => .float,
    "Bool" => .bool_,
    "Array" => .array,
    _ => throw ArgumentError('Unknown GlobalParameterType value: $value'),
  };
}
