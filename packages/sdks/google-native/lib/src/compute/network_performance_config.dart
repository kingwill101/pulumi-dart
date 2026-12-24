// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_performance_config_external_ip_egress_bandwidth_tier.dart';
import 'network_performance_config_total_egress_bandwidth_tier.dart';

class const NetworkPerformanceConfig({
  final pulumi.Input<NetworkPerformanceConfigExternalIpEgressBandwidthTier?>?
  externalIpEgressBandwidthTier,
  final pulumi.Input<NetworkPerformanceConfigTotalEgressBandwidthTier?>?
  totalEgressBandwidthTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalIpEgressBandwidthTier':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPerformanceConfigExternalIpEgressBandwidthTier,
            String
          >(externalIpEgressBandwidthTier, (value) => value.wireValue),
      'totalEgressBandwidthTier':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPerformanceConfigTotalEgressBandwidthTier,
            String
          >(totalEgressBandwidthTier, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalIpEgressBandwidthTier: pulumi.decodeEnumOptionalInput(
        map['externalIpEgressBandwidthTier'],
        NetworkPerformanceConfigExternalIpEgressBandwidthTier.fromValue,
      ),
      totalEgressBandwidthTier: pulumi.decodeEnumOptionalInput(
        map['totalEgressBandwidthTier'],
        NetworkPerformanceConfigTotalEgressBandwidthTier.fromValue,
      ),
    );
  }
}
