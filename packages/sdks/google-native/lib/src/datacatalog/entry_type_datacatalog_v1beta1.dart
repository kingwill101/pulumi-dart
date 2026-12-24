import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the entry. Only used for Entries with types in the EntryType enum.
enum EntryTypeDatacatalogV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  entryTypeUnspecified("ENTRY_TYPE_UNSPECIFIED"),
  table("TABLE"),
  model("MODEL"),
  dataStream("DATA_STREAM"),
  fileset("FILESET");

  static EntryTypeDatacatalogV1beta1 fromValue(String value) => switch (value) {
    "ENTRY_TYPE_UNSPECIFIED" => .entryTypeUnspecified,
    "TABLE" => .table,
    "MODEL" => .model,
    "DATA_STREAM" => .dataStream,
    "FILESET" => .fileset,
    _ => throw ArgumentError(
      'Unknown EntryTypeDatacatalogV1beta1 value: $value',
    ),
  };
}
