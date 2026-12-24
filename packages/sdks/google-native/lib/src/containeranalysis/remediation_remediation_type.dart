import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of remediation that can be applied.
enum RemediationRemediationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  remediationTypeUnspecified("REMEDIATION_TYPE_UNSPECIFIED"),
  mitigation("MITIGATION"),
  noFixPlanned("NO_FIX_PLANNED"),
  noneAvailable("NONE_AVAILABLE"),
  vendorFix("VENDOR_FIX"),
  workaround("WORKAROUND");

  static RemediationRemediationType fromValue(String value) => switch (value) {
    "REMEDIATION_TYPE_UNSPECIFIED" => .remediationTypeUnspecified,
    "MITIGATION" => .mitigation,
    "NO_FIX_PLANNED" => .noFixPlanned,
    "NONE_AVAILABLE" => .noneAvailable,
    "VENDOR_FIX" => .vendorFix,
    "WORKAROUND" => .workaround,
    _ => throw ArgumentError(
      'Unknown RemediationRemediationType value: $value',
    ),
  };
}
