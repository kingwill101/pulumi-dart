// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_host_pool_scheduled_agent_update.dart';

/// Result data returned by getHostPool.
class const GetHostPoolResult({
  /// The custom RDP properties string for the Virtual Desktop Host Pool.
  final String? customRdpProperties,

  /// The description for the Virtual Desktop Host Pool.
  final String? description,

  /// The friendly name for the Virtual Desktop Host Pool.
  final String? friendlyName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The type of load balancing performed by the Host Pool
  final String? loadBalancerType,

  /// The location/region where the Virtual Desktop Host Pool is located.
  final String? location,

  /// The maximum number of users that can have concurrent sessions on a session host.
  final int? maximumSessionsAllowed,
  final String? name,

  /// The type of personal desktop assignment in use by the Host Pool
  final String? personalDesktopAssignmentType,

  /// The preferred Application Group type for the Virtual Desktop Host Pool.
  final String? preferredAppGroupType,
  final String? resourceGroupName,

  /// A `scheduledAgentUpdates` block as defined below.
  final List<GetHostPoolScheduledAgentUpdate>? scheduledAgentUpdates,

  /// Returns `true` if the Start VM on Connection Feature is enabled.
  final bool? startVmOnConnect,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// The type of the Virtual Desktop Host Pool.
  final String? type,

  /// Returns `true` if the Host Pool is in Validation mode.
  final bool? validateEnvironment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRdpProperties': ?customRdpProperties,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'id': ?id,
      'loadBalancerType': ?loadBalancerType,
      'location': ?location,
      'maximumSessionsAllowed': ?maximumSessionsAllowed,
      'name': ?name,
      'personalDesktopAssignmentType': ?personalDesktopAssignmentType,
      'preferredAppGroupType': ?preferredAppGroupType,
      'resourceGroupName': ?resourceGroupName,
      'scheduledAgentUpdates': ?switch (scheduledAgentUpdates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHostPoolScheduledAgentUpdate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'startVmOnConnect': ?startVmOnConnect,
      'tags': ?tags,
      'type': ?type,
      'validateEnvironment': ?validateEnvironment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRdpProperties: pulumi.decodeOptional(
        map['customRdpProperties'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancerType: pulumi.decodeOptional(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maximumSessionsAllowed: pulumi.decodeOptional(
        map['maximumSessionsAllowed'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      personalDesktopAssignmentType: pulumi.decodeOptional(
        map['personalDesktopAssignmentType'],
        pulumi.decodeString,
      ),
      preferredAppGroupType: pulumi.decodeOptional(
        map['preferredAppGroupType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduledAgentUpdates: pulumi.decodeOptional(
        map['scheduledAgentUpdates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHostPoolScheduledAgentUpdate.fromMap,
        ),
      ),
      startVmOnConnect: pulumi.decodeOptional(
        map['startVmOnConnect'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validateEnvironment: pulumi.decodeOptional(
        map['validateEnvironment'],
        pulumi.decodeBool,
      ),
    );
  }
}
