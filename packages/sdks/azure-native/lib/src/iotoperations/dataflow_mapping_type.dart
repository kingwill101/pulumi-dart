import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of transformation.
enum DataflowMappingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  newProperties("NewProperties"),
  rename("Rename"),
  compute("Compute"),
  passThrough("PassThrough"),
  builtInFunction("BuiltInFunction");

  static DataflowMappingType fromValue(String value) => switch (value) {
    "NewProperties" => .newProperties,
    "Rename" => .rename,
    "Compute" => .compute,
    "PassThrough" => .passThrough,
    "BuiltInFunction" => .builtInFunction,
    _ => throw ArgumentError('Unknown DataflowMappingType value: $value'),
  };
}
