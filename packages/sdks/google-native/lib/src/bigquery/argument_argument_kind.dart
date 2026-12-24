import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Defaults to FIXED_TYPE.
enum ArgumentArgumentKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  argumentKindUnspecified("ARGUMENT_KIND_UNSPECIFIED"),
  fixedType("FIXED_TYPE"),
  anyType("ANY_TYPE");

  static ArgumentArgumentKind fromValue(String value) => switch (value) {
    "ARGUMENT_KIND_UNSPECIFIED" => .argumentKindUnspecified,
    "FIXED_TYPE" => .fixedType,
    "ANY_TYPE" => .anyType,
    _ => throw ArgumentError('Unknown ArgumentArgumentKind value: $value'),
  };
}
