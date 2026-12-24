import 'package:pulumi/pulumi.dart' as pulumi;

/// Traffic VPC egress settings. If not provided, it defaults to PRIVATE_RANGES_ONLY.
enum GoogleCloudRunV2VpcAccessEgress(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vpcEgressUnspecified("VPC_EGRESS_UNSPECIFIED"),
  allTraffic("ALL_TRAFFIC"),
  privateRangesOnly("PRIVATE_RANGES_ONLY");

  static GoogleCloudRunV2VpcAccessEgress fromValue(String value) =>
      switch (value) {
        "VPC_EGRESS_UNSPECIFIED" => .vpcEgressUnspecified,
        "ALL_TRAFFIC" => .allTraffic,
        "PRIVATE_RANGES_ONLY" => .privateRangesOnly,
        _ => throw ArgumentError(
          'Unknown GoogleCloudRunV2VpcAccessEgress value: $value',
        ),
      };
}
