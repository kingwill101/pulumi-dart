import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the write behavior when upserting documents into Azure Search Index.
enum AzureSearchIndexWriteBehaviorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  merge("Merge"),
  upload("Upload");

  static AzureSearchIndexWriteBehaviorType fromValue(String value) =>
      switch (value) {
        "Merge" => .merge,
        "Upload" => .upload,
        _ => throw ArgumentError(
          'Unknown AzureSearchIndexWriteBehaviorType value: $value',
        ),
      };
}
