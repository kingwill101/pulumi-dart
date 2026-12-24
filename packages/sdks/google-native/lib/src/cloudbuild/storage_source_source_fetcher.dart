import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Option to specify the tool to fetch the source file for the build.
enum StorageSourceSourceFetcher(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sourceFetcherUnspecified("SOURCE_FETCHER_UNSPECIFIED"),
  gsutil("GSUTIL"),
  gcsFetcher("GCS_FETCHER");

  static StorageSourceSourceFetcher fromValue(String value) => switch (value) {
    "SOURCE_FETCHER_UNSPECIFIED" => .sourceFetcherUnspecified,
    "GSUTIL" => .gsutil,
    "GCS_FETCHER" => .gcsFetcher,
    _ => throw ArgumentError(
      'Unknown StorageSourceSourceFetcher value: $value',
    ),
  };
}
