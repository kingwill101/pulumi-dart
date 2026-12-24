// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_origin_group_health_probe.dart';
import 'get_frontdoor_origin_group_load_balancing.dart';

/// Result data returned by getFrontdoorOriginGroup.
class const GetFrontdoorOriginGroupResult({
  /// Specifies the ID of the Front Door Profile within which this Front Door Origin Group exists.
  final String? cdnFrontdoorProfileId,

  /// A `healthProbe` block as defined below.
  final List<GetFrontdoorOriginGroupHealthProbe>? healthProbes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `loadBalancing` block as defined below.
  final List<GetFrontdoorOriginGroupLoadBalancing>? loadBalancings,
  final String? name,
  final String? profileName,
  final String? resourceGroupName,
  final int? restoreTrafficTimeToHealedOrNewEndpointInMinutes,

  /// Specifies whether session affinity is enabled on this host.
  final bool? sessionAffinityEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': ?cdnFrontdoorProfileId,
      'healthProbes': ?switch (healthProbes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFrontdoorOriginGroupHealthProbe,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'loadBalancings': ?switch (loadBalancings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFrontdoorOriginGroupLoadBalancing,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'profileName': ?profileName,
      'resourceGroupName': ?resourceGroupName,
      'restoreTrafficTimeToHealedOrNewEndpointInMinutes':
          ?restoreTrafficTimeToHealedOrNewEndpointInMinutes,
      'sessionAffinityEnabled': ?sessionAffinityEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeOptional(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      healthProbes: pulumi.decodeOptional(
        map['healthProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorOriginGroupHealthProbe.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancings: pulumi.decodeOptional(
        map['loadBalancings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorOriginGroupLoadBalancing.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profileName: pulumi.decodeOptional(
        map['profileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restoreTrafficTimeToHealedOrNewEndpointInMinutes: pulumi.decodeOptional(
        map['restoreTrafficTimeToHealedOrNewEndpointInMinutes'],
        pulumi.decodeInt,
      ),
      sessionAffinityEnabled: pulumi.decodeOptional(
        map['sessionAffinityEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
