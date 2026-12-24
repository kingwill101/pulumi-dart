// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_performance_config_external_ip_egress_bandwidth_tier.dart';
import 'network_performance_config_total_egress_bandwidth_tier_container_v1beta1.dart';

/// Configuration of all network bandwidth tiers
class const NetworkPerformanceConfigContainerV1beta1({
  /// Specifies the network bandwidth tier for the NodePool for traffic to external/public IP addresses.
  final pulumi.Input<NetworkPerformanceConfigExternalIpEgressBandwidthTier?>?
  externalIpEgressBandwidthTier,

  /// Specifies the total network bandwidth tier for the NodePool.
  final pulumi.Input<
    NetworkPerformanceConfigTotalEgressBandwidthTierContainerV1beta1?
  >?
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
            NetworkPerformanceConfigTotalEgressBandwidthTierContainerV1beta1,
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
        NetworkPerformanceConfigTotalEgressBandwidthTierContainerV1beta1
            .fromValue,
      ),
    );
  }
}
