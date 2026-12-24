import 'package:pulumi/pulumi.dart' as pulumi;

/// Indexes with a collection query scope specified allow queries against a collection that is the child of a specific document, specified at query time, and that has the same collection id. Indexes with a collection group query scope specified allow queries against all collections descended from a specific document, specified at query time, and that have the same collection id as this index.
enum IndexQueryScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  queryScopeUnspecified("QUERY_SCOPE_UNSPECIFIED"),
  collection("COLLECTION"),
  collectionGroup("COLLECTION_GROUP"),
  collectionRecursive("COLLECTION_RECURSIVE");

  static IndexQueryScope fromValue(String value) => switch (value) {
    "QUERY_SCOPE_UNSPECIFIED" => .queryScopeUnspecified,
    "COLLECTION" => .collection,
    "COLLECTION_GROUP" => .collectionGroup,
    "COLLECTION_RECURSIVE" => .collectionRecursive,
    _ => throw ArgumentError('Unknown IndexQueryScope value: $value'),
  };
}
