import 'package:pulumi/pulumi.dart' as pulumi;

/// If this is a primitive type then this field is the type of the primitive For example, STRING. Leave unspecified for composite types.
enum TypePrimitiveHealthcareV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  primitiveUnspecified("PRIMITIVE_UNSPECIFIED"),
  string_("STRING"),
  varies("VARIES"),
  unescapedString("UNESCAPED_STRING");

  static TypePrimitiveHealthcareV1beta1 fromValue(String value) =>
      switch (value) {
        "PRIMITIVE_UNSPECIFIED" => .primitiveUnspecified,
        "STRING" => .string_,
        "VARIES" => .varies,
        "UNESCAPED_STRING" => .unescapedString,
        _ => throw ArgumentError(
          'Unknown TypePrimitiveHealthcareV1beta1 value: $value',
        ),
      };
}
