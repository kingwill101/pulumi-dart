import 'package:pulumi/pulumi.dart' as pulumi;

/// The license type to use in OS adaptation.
enum TargetVMDetailsLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("DEFAULT"),
  payg("PAYG"),
  byol("BYOL");

  static TargetVMDetailsLicenseType fromValue(String value) => switch (value) {
    "DEFAULT" => .default_,
    "PAYG" => .payg,
    "BYOL" => .byol,
    _ => throw ArgumentError(
      'Unknown TargetVMDetailsLicenseType value: $value',
    ),
  };
}
