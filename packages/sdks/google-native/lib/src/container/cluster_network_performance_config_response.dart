// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of network bandwidth tiers
class const ClusterNetworkPerformanceConfigResponse({
  /// Specifies the total network bandwidth tier for NodePools in the cluster.
  required final pulumi.Input<String> totalEgressBandwidthTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'totalEgressBandwidthTier': totalEgressBandwidthTier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      totalEgressBandwidthTier: pulumi.decodeInput(
        map['totalEgressBandwidthTier'],
        pulumi.decodeString,
      ),
    );
  }
}
