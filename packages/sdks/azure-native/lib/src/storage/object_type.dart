import 'package:pulumi/pulumi.dart' as pulumi;

/// This is a required field. This field specifies the scope of the inventory created either at the blob or container level.
enum ObjectType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBlob("Blob"),
  valueContainer("Container");

  static ObjectType fromValue(String value) => switch (value) {
    "Blob" => .valueBlob,
    "Container" => .valueContainer,
    _ => throw ArgumentError('Unknown ObjectType value: $value'),
  };
}
