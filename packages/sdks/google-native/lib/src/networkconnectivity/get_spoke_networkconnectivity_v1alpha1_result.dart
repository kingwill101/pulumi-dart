// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_appliance_instance_response_networkconnectivity_v1alpha1.dart';

/// Result data returned by getSpoke.
class const GetSpokeNetworkconnectivityV1alpha1Result({
  /// The time when the Spoke was created.
  final String? createTime,

  /// Short description of the spoke resource
  final String? description,

  /// The resource URL of the hub resource that the spoke is attached to
  final String? hub,

  /// User-defined labels.
  final Map<String, String>? labels,

  /// The URIs of linked interconnect attachment resources
  final List<String>? linkedInterconnectAttachments,

  /// The URIs of linked Router appliance resources
  final List<RouterApplianceInstanceResponseNetworkconnectivityV1alpha1>?
  linkedRouterApplianceInstances,

  /// The URIs of linked VPN tunnel resources
  final List<String>? linkedVpnTunnels,

  /// Immutable. The name of a Spoke resource.
  final String? name,

  /// The current lifecycle state of this Hub.
  final String? state,

  /// Google-generated UUID for this resource. This is unique across all Spoke resources. If a Spoke resource is deleted and another with the same name is created, it gets a different unique_id.
  final String? uniqueId,

  /// The time when the Spoke was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'hub': ?hub,
      'labels': ?labels,
      'linkedInterconnectAttachments': ?linkedInterconnectAttachments,
      'linkedRouterApplianceInstances':
          ?switch (linkedRouterApplianceInstances) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                RouterApplianceInstanceResponseNetworkconnectivityV1alpha1,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'linkedVpnTunnels': ?linkedVpnTunnels,
      'name': ?name,
      'state': ?state,
      'uniqueId': ?uniqueId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      hub: pulumi.decodeOptional(map['hub'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linkedInterconnectAttachments: pulumi.decodeOptional(
        map['linkedInterconnectAttachments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      linkedRouterApplianceInstances: pulumi.decodeOptional(
        map['linkedRouterApplianceInstances'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterApplianceInstanceResponseNetworkconnectivityV1alpha1.fromMap,
        ),
      ),
      linkedVpnTunnels: pulumi.decodeOptional(
        map['linkedVpnTunnels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uniqueId: pulumi.decodeOptional(map['uniqueId'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
