import 'package:pulumi/pulumi.dart' as pulumi;

/// The category of the commitment. Category MACHINE specifies commitments composed of machine resources such as VCPU or MEMORY, listed in resources. Category LICENSE specifies commitments composed of software licenses, listed in licenseResources. Note that only MACHINE commitments should have a Type specified.
enum RegionCommitmentCategoryComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  categoryUnspecified("CATEGORY_UNSPECIFIED"),
  license("LICENSE"),
  machine("MACHINE");

  static RegionCommitmentCategoryComputeV1 fromValue(String value) =>
      switch (value) {
        "CATEGORY_UNSPECIFIED" => .categoryUnspecified,
        "LICENSE" => .license,
        "MACHINE" => .machine,
        _ => throw ArgumentError(
          'Unknown RegionCommitmentCategoryComputeV1 value: $value',
        ),
      };
}
