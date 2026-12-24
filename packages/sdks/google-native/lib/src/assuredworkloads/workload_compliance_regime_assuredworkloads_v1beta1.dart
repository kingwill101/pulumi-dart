import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. Compliance Regime associated with this workload.
enum WorkloadComplianceRegimeAssuredworkloadsV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  complianceRegimeUnspecified("COMPLIANCE_REGIME_UNSPECIFIED"),
  il4("IL4"),
  cjis("CJIS"),
  fedrampHigh("FEDRAMP_HIGH"),
  fedrampModerate("FEDRAMP_MODERATE"),
  usRegionalAccess("US_REGIONAL_ACCESS"),
  hipaa("HIPAA"),
  hitrust("HITRUST"),
  euRegionsAndSupport("EU_REGIONS_AND_SUPPORT"),
  caRegionsAndSupport("CA_REGIONS_AND_SUPPORT"),
  itar("ITAR"),
  auRegionsAndUsSupport("AU_REGIONS_AND_US_SUPPORT"),
  assuredWorkloadsForPartners("ASSURED_WORKLOADS_FOR_PARTNERS"),
  isrRegions("ISR_REGIONS"),
  isrRegionsAndSupport("ISR_REGIONS_AND_SUPPORT"),
  caProtectedB("CA_PROTECTED_B"),
  il5("IL5"),
  il2("IL2"),
  jpRegionsAndSupport("JP_REGIONS_AND_SUPPORT");

  static WorkloadComplianceRegimeAssuredworkloadsV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "COMPLIANCE_REGIME_UNSPECIFIED" => .complianceRegimeUnspecified,
    "IL4" => .il4,
    "CJIS" => .cjis,
    "FEDRAMP_HIGH" => .fedrampHigh,
    "FEDRAMP_MODERATE" => .fedrampModerate,
    "US_REGIONAL_ACCESS" => .usRegionalAccess,
    "HIPAA" => .hipaa,
    "HITRUST" => .hitrust,
    "EU_REGIONS_AND_SUPPORT" => .euRegionsAndSupport,
    "CA_REGIONS_AND_SUPPORT" => .caRegionsAndSupport,
    "ITAR" => .itar,
    "AU_REGIONS_AND_US_SUPPORT" => .auRegionsAndUsSupport,
    "ASSURED_WORKLOADS_FOR_PARTNERS" => .assuredWorkloadsForPartners,
    "ISR_REGIONS" => .isrRegions,
    "ISR_REGIONS_AND_SUPPORT" => .isrRegionsAndSupport,
    "CA_PROTECTED_B" => .caProtectedB,
    "IL5" => .il5,
    "IL2" => .il2,
    "JP_REGIONS_AND_SUPPORT" => .jpRegionsAndSupport,
    _ => throw ArgumentError(
      'Unknown WorkloadComplianceRegimeAssuredworkloadsV1beta1 value: $value',
    ),
  };
}
