import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the tabs when creating / cloning / editing a package.
enum PackageStudioTabs(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnspecified("Unspecified"),
  valueBasicsTab("BasicsTab"),
  valueConfigureTestTab("ConfigureTestTab"),
  valueEditPackageTab("EditPackageTab"),
  valueTestMatrixTab("TestMatrixTab"),
  valueTagsTab("TagsTab"),
  valueReviewAndCreateTab("ReviewAndCreateTab");

  static PackageStudioTabs fromValue(String value) => switch (value) {
    "Unspecified" => .valueUnspecified,
    "BasicsTab" => .valueBasicsTab,
    "ConfigureTestTab" => .valueConfigureTestTab,
    "EditPackageTab" => .valueEditPackageTab,
    "TestMatrixTab" => .valueTestMatrixTab,
    "TagsTab" => .valueTagsTab,
    "ReviewAndCreateTab" => .valueReviewAndCreateTab,
    _ => throw ArgumentError('Unknown PackageStudioTabs value: $value'),
  };
}
