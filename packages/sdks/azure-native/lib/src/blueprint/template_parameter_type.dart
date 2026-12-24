import 'package:pulumi/pulumi.dart' as pulumi;

/// Allowed data types for Resource Manager template parameters.
enum TemplateParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueString("string"),
  valueArray("array"),
  valueBool("bool"),
  valueInt("int"),
  valueObject("object"),
  valueSecureObject("secureObject"),
  valueSecureString("secureString");

  static TemplateParameterType fromValue(String value) => switch (value) {
    "string" => .valueString,
    "array" => .valueArray,
    "bool" => .valueBool,
    "int" => .valueInt,
    "object" => .valueObject,
    "secureObject" => .valueSecureObject,
    "secureString" => .valueSecureString,
    _ => throw ArgumentError('Unknown TemplateParameterType value: $value'),
  };
}
