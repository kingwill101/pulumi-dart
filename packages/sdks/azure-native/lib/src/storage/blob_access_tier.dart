import 'package:pulumi/pulumi.dart' as pulumi;

/// The access tier of a storage blob.
enum BlobAccessTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHot("Hot"),
  valueCool("Cool"),
  valueArchive("Archive");

  static BlobAccessTier fromValue(String value) => switch (value) {
    "Hot" => .valueHot,
    "Cool" => .valueCool,
    "Archive" => .valueArchive,
    _ => throw ArgumentError('Unknown BlobAccessTier value: $value'),
  };
}
