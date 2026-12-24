// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_discovery_operations_result_features_traffic_stats.dart';

class const GetApiShieldDiscoveryOperationsResultFeatures({
  required final pulumi.Input<
    GetApiShieldDiscoveryOperationsResultFeaturesTrafficStats
  >
  trafficStats,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trafficStats':
          pulumi.Input.mapInputValue<
            GetApiShieldDiscoveryOperationsResultFeaturesTrafficStats,
            Map<String, dynamic>
          >(trafficStats, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trafficStats: pulumi.decodeObjectInput(
        map['trafficStats'],
        GetApiShieldDiscoveryOperationsResultFeaturesTrafficStats.fromMap,
      ),
    );
  }
}
