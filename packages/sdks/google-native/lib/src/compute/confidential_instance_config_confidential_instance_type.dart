import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the type of technology used by the confidential instance.
enum ConfidentialInstanceConfigConfidentialInstanceType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  confidentialInstanceTypeUnspecified("CONFIDENTIAL_INSTANCE_TYPE_UNSPECIFIED"),
  sev("SEV"),
  sevSnp("SEV_SNP"),
  tdx("TDX");

  static ConfidentialInstanceConfigConfidentialInstanceType fromValue(
    String value,
  ) => switch (value) {
    "CONFIDENTIAL_INSTANCE_TYPE_UNSPECIFIED" =>
      .confidentialInstanceTypeUnspecified,
    "SEV" => .sev,
    "SEV_SNP" => .sevSnp,
    "TDX" => .tdx,
    _ => throw ArgumentError(
      'Unknown ConfidentialInstanceConfigConfidentialInstanceType value: $value',
    ),
  };
}
