import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether data in the container may be accessed publicly and the level of access.
enum PublicAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueContainer("Container"),
  valueBlob("Blob"),
  valueNone("None");

  static PublicAccess fromValue(String value) => switch (value) {
    "Container" => .valueContainer,
    "Blob" => .valueBlob,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown PublicAccess value: $value'),
  };
}
