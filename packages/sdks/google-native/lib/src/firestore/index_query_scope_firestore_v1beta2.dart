import 'package:pulumi/pulumi.dart' as pulumi;

/// Indexes with a collection query scope specified allow queries against a collection that is the child of a specific document, specified at query time, and that has the same collection id. Indexes with a collection group query scope specified allow queries against all collections descended from a specific document, specified at query time, and that have the same collection id as this index.
enum IndexQueryScopeFirestoreV1beta2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  queryScopeUnspecified("QUERY_SCOPE_UNSPECIFIED"),
  collection("COLLECTION"),
  collectionGroup("COLLECTION_GROUP");

  static IndexQueryScopeFirestoreV1beta2 fromValue(String value) =>
      switch (value) {
        "QUERY_SCOPE_UNSPECIFIED" => .queryScopeUnspecified,
        "COLLECTION" => .collection,
        "COLLECTION_GROUP" => .collectionGroup,
        _ => throw ArgumentError(
          'Unknown IndexQueryScopeFirestoreV1beta2 value: $value',
        ),
      };
}
