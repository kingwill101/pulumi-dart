import 'package:pulumi/pulumi.dart' as pulumi;

/// Restrict discovery to categories of table types.
enum GooglePrivacyDlpV2DiscoveryBigQueryConditionsTypeCollection(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  bigQueryCollectionUnspecified("BIG_QUERY_COLLECTION_UNSPECIFIED"),
  bigQueryCollectionAllTypes("BIG_QUERY_COLLECTION_ALL_TYPES"),
  bigQueryCollectionOnlySupportedTypes(
    "BIG_QUERY_COLLECTION_ONLY_SUPPORTED_TYPES",
  );

  static GooglePrivacyDlpV2DiscoveryBigQueryConditionsTypeCollection fromValue(
    String value,
  ) => switch (value) {
    "BIG_QUERY_COLLECTION_UNSPECIFIED" => .bigQueryCollectionUnspecified,
    "BIG_QUERY_COLLECTION_ALL_TYPES" => .bigQueryCollectionAllTypes,
    "BIG_QUERY_COLLECTION_ONLY_SUPPORTED_TYPES" =>
      .bigQueryCollectionOnlySupportedTypes,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2DiscoveryBigQueryConditionsTypeCollection value: $value',
    ),
  };
}
