import 'package:pulumi/pulumi.dart' as pulumi;

/// Source Kind to pull the configuration data from.
enum SourceKindType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGitRepository("GitRepository"),
  valueBucket("Bucket"),
  valueAzureBlob("AzureBlob");

  static SourceKindType fromValue(String value) => switch (value) {
    "GitRepository" => .valueGitRepository,
    "Bucket" => .valueBucket,
    "AzureBlob" => .valueAzureBlob,
    _ => throw ArgumentError('Unknown SourceKindType value: $value'),
  };
}
