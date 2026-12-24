import 'package:pulumi/pulumi.dart' as pulumi;

/// When set to ``PublishedVersions``, Lambda creates a snapshot of the execution environment when you publish a function version.
enum SnapStartResponseApplyOn(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  publishedVersions("PublishedVersions");

  static SnapStartResponseApplyOn fromValue(String value) => switch (value) {
    "None" => .none,
    "PublishedVersions" => .publishedVersions,
    _ => throw ArgumentError('Unknown SnapStartResponseApplyOn value: $value'),
  };
}
