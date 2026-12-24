// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadComputeInstanceRestorePropertiesNetworkPerformanceConfig({
  /// Possible values are: `TIER_UNSPECIFIED`, `DEFAULT`, `TIER_1`.
  final pulumi.Input<String?>? totalEgressBandwidthTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'totalEgressBandwidthTier': ?totalEgressBandwidthTier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      totalEgressBandwidthTier: pulumi.decodeOptionalInput(
        map['totalEgressBandwidthTier'],
        pulumi.decodeString,
      ),
    );
  }
}
