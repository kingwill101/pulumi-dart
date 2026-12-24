import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the type of technology used by the confidential instance.
enum ConfidentialInstanceConfigConfidentialInstanceTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  confidentialInstanceTypeUnspecified("CONFIDENTIAL_INSTANCE_TYPE_UNSPECIFIED"),
  sev("SEV"),
  sevSnp("SEV_SNP");

  static ConfidentialInstanceConfigConfidentialInstanceTypeComputeBeta
  fromValue(String value) => switch (value) {
    "CONFIDENTIAL_INSTANCE_TYPE_UNSPECIFIED" =>
      .confidentialInstanceTypeUnspecified,
    "SEV" => .sev,
    "SEV_SNP" => .sevSnp,
    _ => throw ArgumentError(
      'Unknown ConfidentialInstanceConfigConfidentialInstanceTypeComputeBeta value: $value',
    ),
  };
}
