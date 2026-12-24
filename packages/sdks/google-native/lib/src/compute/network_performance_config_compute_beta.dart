// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_performance_config_total_egress_bandwidth_tier_compute_beta.dart';

class const NetworkPerformanceConfigComputeBeta({
  final pulumi.Input<
    NetworkPerformanceConfigTotalEgressBandwidthTierComputeBeta?
  >?
  totalEgressBandwidthTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'totalEgressBandwidthTier':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPerformanceConfigTotalEgressBandwidthTierComputeBeta,
            String
          >(totalEgressBandwidthTier, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      totalEgressBandwidthTier: pulumi.decodeEnumOptionalInput(
        map['totalEgressBandwidthTier'],
        NetworkPerformanceConfigTotalEgressBandwidthTierComputeBeta.fromValue,
      ),
    );
  }
}
