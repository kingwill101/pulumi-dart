import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the property.
enum PropertyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueString("String");

  static PropertyType fromValue(String value) => switch (value) {
    "String" => .valueString,
    _ => throw ArgumentError('Unknown PropertyType value: $value'),
  };
}
