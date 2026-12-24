// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_traffic_manager_profile_dns_config.dart';
import 'get_traffic_manager_profile_monitor_config.dart';

/// Result data returned by getTrafficManagerProfile.
class const GetTrafficManagerProfileResult({
  /// This block specifies the DNS configuration of the Profile.
  final List<GetTrafficManagerProfileDnsConfig>? dnsConfigs,

  /// The FQDN of the created Profile.
  final String? fqdn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// This block specifies the Endpoint monitoring configuration for the Profile.
  final List<GetTrafficManagerProfileMonitorConfig>? monitorConfigs,

  /// The name of the custom header.
  final String? name,

  /// The status of the profile.
  final String? profileStatus,
  final String? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// Specifies the algorithm used to route traffic.
  final String? trafficRoutingMethod,

  /// Indicates whether Traffic View is enabled for the Traffic Manager profile.
  final bool? trafficViewEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsConfigs': ?switch (dnsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTrafficManagerProfileDnsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fqdn': ?fqdn,
      'id': ?id,
      'monitorConfigs': ?switch (monitorConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTrafficManagerProfileMonitorConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'profileStatus': ?profileStatus,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'trafficRoutingMethod': ?trafficRoutingMethod,
      'trafficViewEnabled': ?trafficViewEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsConfigs: pulumi.decodeOptional(
        map['dnsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTrafficManagerProfileDnsConfig.fromMap,
        ),
      ),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      monitorConfigs: pulumi.decodeOptional(
        map['monitorConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTrafficManagerProfileMonitorConfig.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profileStatus: pulumi.decodeOptional(
        map['profileStatus'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficRoutingMethod: pulumi.decodeOptional(
        map['trafficRoutingMethod'],
        pulumi.decodeString,
      ),
      trafficViewEnabled: pulumi.decodeOptional(
        map['trafficViewEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
