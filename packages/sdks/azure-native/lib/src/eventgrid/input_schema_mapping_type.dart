import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the custom mapping
enum InputSchemaMappingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueJson("Json");

  static InputSchemaMappingType fromValue(String value) => switch (value) {
    "Json" => .valueJson,
    _ => throw ArgumentError('Unknown InputSchemaMappingType value: $value'),
  };
}
