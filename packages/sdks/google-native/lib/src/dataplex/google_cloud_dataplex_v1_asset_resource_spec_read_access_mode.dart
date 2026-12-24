import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Determines how read permissions are handled for each asset and their associated tables. Only available to storage buckets assets.
enum GoogleCloudDataplexV1AssetResourceSpecReadAccessMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  accessModeUnspecified("ACCESS_MODE_UNSPECIFIED"),
  direct("DIRECT"),
  managed("MANAGED");

  static GoogleCloudDataplexV1AssetResourceSpecReadAccessMode fromValue(
    String value,
  ) => switch (value) {
    "ACCESS_MODE_UNSPECIFIED" => .accessModeUnspecified,
    "DIRECT" => .direct,
    "MANAGED" => .managed,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDataplexV1AssetResourceSpecReadAccessMode value: $value',
    ),
  };
}
