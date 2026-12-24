import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of a storage blob to be created.
enum BlobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBlock("Block"),
  valueAppend("Append");

  static BlobType fromValue(String value) => switch (value) {
    "Block" => .valueBlock,
    "Append" => .valueAppend,
    _ => throw ArgumentError('Unknown BlobType value: $value'),
  };
}
