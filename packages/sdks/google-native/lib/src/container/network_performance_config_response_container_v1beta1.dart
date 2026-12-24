// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of all network bandwidth tiers
class const NetworkPerformanceConfigResponseContainerV1beta1({
  /// Specifies the network bandwidth tier for the NodePool for traffic to external/public IP addresses.
  required final pulumi.Input<String> externalIpEgressBandwidthTier,

  /// Specifies the total network bandwidth tier for the NodePool.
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
