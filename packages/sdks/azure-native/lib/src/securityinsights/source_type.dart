import 'package:pulumi/pulumi.dart' as pulumi;

/// The sourceType of the watchlist
enum SourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLocal("Local"),
  valueAzureStorage("AzureStorage");

  static SourceType fromValue(String value) => switch (value) {
    "Local" => .valueLocal,
    "AzureStorage" => .valueAzureStorage,
    _ => throw ArgumentError('Unknown SourceType value: $value'),
  };
}
