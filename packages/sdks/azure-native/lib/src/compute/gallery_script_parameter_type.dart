import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of the Gallery Script parameter. Possible values are: String, Int, Double, Boolean, Enum
enum GalleryScriptParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  string_("String"),
  int_("Int"),
  double_("Double"),
  boolean("Boolean"),
  enum_("Enum");

  static GalleryScriptParameterType fromValue(String value) => switch (value) {
    "String" => .string_,
    "Int" => .int_,
    "Double" => .double_,
    "Boolean" => .boolean,
    "Enum" => .enum_,
    _ => throw ArgumentError(
      'Unknown GalleryScriptParameterType value: $value',
    ),
  };
}
