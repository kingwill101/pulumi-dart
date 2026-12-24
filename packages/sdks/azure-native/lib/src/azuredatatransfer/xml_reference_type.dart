import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the method for referencing the xml schema.
enum XmlReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  inline("Inline");

  static XmlReferenceType fromValue(String value) => switch (value) {
    "Inline" => .inline,
    _ => throw ArgumentError('Unknown XmlReferenceType value: $value'),
  };
}
