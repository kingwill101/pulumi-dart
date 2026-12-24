import 'package:pulumi/pulumi.dart' as pulumi;

/// Edition of the capacity commitment.
enum CapacityCommitmentEdition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  editionUnspecified("EDITION_UNSPECIFIED"),
  standard("STANDARD"),
  enterprise("ENTERPRISE"),
  enterprisePlus("ENTERPRISE_PLUS");

  static CapacityCommitmentEdition fromValue(String value) => switch (value) {
    "EDITION_UNSPECIFIED" => .editionUnspecified,
    "STANDARD" => .standard,
    "ENTERPRISE" => .enterprise,
    "ENTERPRISE_PLUS" => .enterprisePlus,
    _ => throw ArgumentError('Unknown CapacityCommitmentEdition value: $value'),
  };
}
