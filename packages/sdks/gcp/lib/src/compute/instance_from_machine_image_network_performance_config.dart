// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceFromMachineImageNetworkPerformanceConfig({
  /// The egress bandwidth tier to enable. Possible values:TIER_1, DEFAULT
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
