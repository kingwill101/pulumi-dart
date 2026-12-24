// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkPerformanceConfigResponse({
  required final pulumi.Input<String> externalIpEgressBandwidthTier,
  required final pulumi.Input<String> totalEgressBandwidthTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalIpEgressBandwidthTier': externalIpEgressBandwidthTier,
      'totalEgressBandwidthTier': totalEgressBandwidthTier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalIpEgressBandwidthTier: pulumi.decodeInput(
        map['externalIpEgressBandwidthTier'],
        pulumi.decodeString,
      ),
      totalEgressBandwidthTier: pulumi.decodeInput(
        map['totalEgressBandwidthTier'],
        pulumi.decodeString,
      ),
    );
  }
}
