import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. Type of resource.
enum GoogleCloudDataplexV1AssetResourceSpecType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  storageBucket("STORAGE_BUCKET"),
  bigqueryDataset("BIGQUERY_DATASET");

  static GoogleCloudDataplexV1AssetResourceSpecType fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "STORAGE_BUCKET" => .storageBucket,
        "BIGQUERY_DATASET" => .bigqueryDataset,
        _ => throw ArgumentError(
          'Unknown GoogleCloudDataplexV1AssetResourceSpecType value: $value',
        ),
      };
}
