import 'package:pulumi/pulumi.dart' as pulumi;

/// Set ``ApplyOn`` to ``PublishedVersions`` to create a snapshot of the initialized execution environment when you publish a function version.
enum SnapStartApplyOn(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  publishedVersions("PublishedVersions");

  static SnapStartApplyOn fromValue(String value) => switch (value) {
    "None" => .none,
    "PublishedVersions" => .publishedVersions,
    _ => throw ArgumentError('Unknown SnapStartApplyOn value: $value'),
  };
}
