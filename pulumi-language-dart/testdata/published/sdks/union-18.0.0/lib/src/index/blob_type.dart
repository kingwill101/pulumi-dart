import 'package:pulumi/pulumi.dart' as pulumi;

enum BlobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBlock("Block"),
  valueAppend("Append"),
  valuePage("Page");

  static BlobType fromValue(String value) => switch (value) {
    "Block" => .valueBlock,
    "Append" => .valueAppend,
    "Page" => .valuePage,
    _ => throw ArgumentError('Unknown BlobType value: $value'),
  };
}
