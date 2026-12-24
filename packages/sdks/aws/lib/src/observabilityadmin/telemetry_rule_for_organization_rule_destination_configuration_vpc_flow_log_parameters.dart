// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TelemetryRuleForOrganizationRuleDestinationConfigurationVpcFlowLogParameters({
  /// Format string for VPC Flow Log entries.
  final pulumi.Input<String?>? logFormat,

  /// Maximum interval (in seconds) between the capture of flow log records. Valid values: `60`, `600`.
  final pulumi.Input<int?>? maxAggregationInterval,

  /// Type of traffic to log. Valid values: `ACCEPT`, `REJECT`, `ALL`.
  final pulumi.Input<String?>? trafficType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logFormat': ?logFormat,
      'maxAggregationInterval': ?maxAggregationInterval,
      'trafficType': ?trafficType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logFormat: pulumi.decodeOptionalInput(
        map['logFormat'],
        pulumi.decodeString,
      ),
      maxAggregationInterval: pulumi.decodeOptionalInput(
        map['maxAggregationInterval'],
        pulumi.decodeInt,
      ),
      trafficType: pulumi.decodeOptionalInput(
        map['trafficType'],
        pulumi.decodeString,
      ),
    );
  }
}
