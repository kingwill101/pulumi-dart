import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of variable that this is
enum CustomParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bool_("Bool"),
  object_("Object"),
  string_("String");

  static CustomParameterType fromValue(String value) => switch (value) {
    "Bool" => .bool_,
    "Object" => .object_,
    "String" => .string_,
    _ => throw ArgumentError('Unknown CustomParameterType value: $value'),
  };
}
