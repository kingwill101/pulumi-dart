import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Partner regime associated with this workload.
enum WorkloadPartnerAssuredworkloadsV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  partnerUnspecified("PARTNER_UNSPECIFIED"),
  localControlsByS3ns("LOCAL_CONTROLS_BY_S3NS"),
  sovereignControlsByTSystems("SOVEREIGN_CONTROLS_BY_T_SYSTEMS"),
  sovereignControlsBySiaMinsait("SOVEREIGN_CONTROLS_BY_SIA_MINSAIT"),
  sovereignControlsByPsn("SOVEREIGN_CONTROLS_BY_PSN");

  static WorkloadPartnerAssuredworkloadsV1beta1 fromValue(String value) =>
      switch (value) {
        "PARTNER_UNSPECIFIED" => .partnerUnspecified,
        "LOCAL_CONTROLS_BY_S3NS" => .localControlsByS3ns,
        "SOVEREIGN_CONTROLS_BY_T_SYSTEMS" => .sovereignControlsByTSystems,
        "SOVEREIGN_CONTROLS_BY_SIA_MINSAIT" => .sovereignControlsBySiaMinsait,
        "SOVEREIGN_CONTROLS_BY_PSN" => .sovereignControlsByPsn,
        _ => throw ArgumentError(
          'Unknown WorkloadPartnerAssuredworkloadsV1beta1 value: $value',
        ),
      };
}
