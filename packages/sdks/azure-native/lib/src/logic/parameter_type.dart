import 'package:pulumi/pulumi.dart' as pulumi;

/// The type.
enum ParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueString("String"),
  valueSecureString("SecureString"),
  valueInt("Int"),
  valueFloat("Float"),
  valueBool("Bool"),
  valueArray("Array"),
  valueObject("Object"),
  valueSecureObject("SecureObject");

  static ParameterType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "String" => .valueString,
    "SecureString" => .valueSecureString,
    "Int" => .valueInt,
    "Float" => .valueFloat,
    "Bool" => .valueBool,
    "Array" => .valueArray,
    "Object" => .valueObject,
    "SecureObject" => .valueSecureObject,
    _ => throw ArgumentError('Unknown ParameterType value: $value'),
  };
}
