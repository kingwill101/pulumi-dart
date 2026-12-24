import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The content config of the data store. If this field is unset, the server behavior defaults to ContentConfig.NO_CONTENT.
enum DataStoreContentConfig(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  contentConfigUnspecified("CONTENT_CONFIG_UNSPECIFIED"),
  noContent("NO_CONTENT"),
  contentRequired("CONTENT_REQUIRED"),
  publicWebsite("PUBLIC_WEBSITE");

  static DataStoreContentConfig fromValue(String value) => switch (value) {
    "CONTENT_CONFIG_UNSPECIFIED" => .contentConfigUnspecified,
    "NO_CONTENT" => .noContent,
    "CONTENT_REQUIRED" => .contentRequired,
    "PUBLIC_WEBSITE" => .publicWebsite,
    _ => throw ArgumentError('Unknown DataStoreContentConfig value: $value'),
  };
}
