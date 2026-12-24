// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_interconnect_attachments_response.dart';
import 'linked_router_appliance_instances_response.dart';
import 'linked_vpc_network_response.dart';
import 'linked_vpn_tunnels_response.dart';
import 'state_reason_response.dart';

/// Result data returned by getSpoke.
class const GetSpokeResult({
  /// The time the spoke was created.
  final String? createTime,

  /// An optional description of the spoke.
  final String? description,

  /// Optional. The name of the group that this spoke is associated with.
  final String? group,

  /// Immutable. The name of the hub that this spoke is attached to.
  final String? hub,

  /// Optional labels in key-value pair format. For more information about labels, see [Requirements for labels](https://cloud.google.com/resource-manager/docs/creating-managing-labels#requirements).
  final Map<String, String>? labels,

  /// VLAN attachments that are associated with the spoke.
  final LinkedInterconnectAttachmentsResponse? linkedInterconnectAttachments,

  /// Router appliance instances that are associated with the spoke.
  final LinkedRouterApplianceInstancesResponse? linkedRouterApplianceInstances,

  /// Optional. VPC network that is associated with the spoke.
  final LinkedVpcNetworkResponse? linkedVpcNetwork,

  /// VPN tunnels that are associated with the spoke.
  final LinkedVpnTunnelsResponse? linkedVpnTunnels,

  /// Immutable. The name of the spoke. Spoke names must be unique. They use the following form: `projects/{project_number}/locations/{region}/spokes/{spoke_id}`
  final String? name,

  /// The reasons for current state of the spoke. Only present when the spoke is in the `INACTIVE` state.
  final List<StateReasonResponse>? reasons,

  /// The type of resource associated with the spoke.
  final String? spokeType,

  /// The current lifecycle state of this spoke.
  final String? state,

  /// The Google-generated UUID for the spoke. This value is unique across all spoke resources. If a spoke is deleted and another with the same name is created, the new spoke is assigned a different `unique_id`.
  final String? uniqueId,

  /// The time the spoke was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'group': ?group,
      'hub': ?hub,
      'labels': ?labels,
      'linkedInterconnectAttachments': ?linkedInterconnectAttachments?.toMap(),
      'linkedRouterApplianceInstances': ?linkedRouterApplianceInstances
          ?.toMap(),
      'linkedVpcNetwork': ?linkedVpcNetwork?.toMap(),
      'linkedVpnTunnels': ?linkedVpnTunnels?.toMap(),
      'name': ?name,
      'reasons': ?switch (reasons) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StateReasonResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'spokeType': ?spokeType,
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
      group: pulumi.decodeOptional(map['group'], pulumi.decodeString),
      hub: pulumi.decodeOptional(map['hub'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      linkedInterconnectAttachments: pulumi.decodeNullableObject(
        map['linkedInterconnectAttachments'],
        LinkedInterconnectAttachmentsResponse.fromMap,
      ),
      linkedRouterApplianceInstances: pulumi.decodeNullableObject(
        map['linkedRouterApplianceInstances'],
        LinkedRouterApplianceInstancesResponse.fromMap,
      ),
      linkedVpcNetwork: pulumi.decodeNullableObject(
        map['linkedVpcNetwork'],
        LinkedVpcNetworkResponse.fromMap,
      ),
      linkedVpnTunnels: pulumi.decodeNullableObject(
        map['linkedVpnTunnels'],
        LinkedVpnTunnelsResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reasons: pulumi.decodeOptional(
        map['reasons'],
        (value) => pulumi.decodeObjectList(value, StateReasonResponse.fromMap),
      ),
      spokeType: pulumi.decodeOptional(map['spokeType'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uniqueId: pulumi.decodeOptional(map['uniqueId'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
