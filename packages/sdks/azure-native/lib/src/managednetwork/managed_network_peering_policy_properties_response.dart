// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_id_response.dart';

/// Properties of a Managed Network Peering Policy
class const ManagedNetworkPeeringPolicyPropertiesResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Gets or sets the hub virtual network ID
  final pulumi.Input<ResourceIdResponse?>? hub,

  /// Gets or sets the mesh group IDs
  final pulumi.Input<List<ResourceIdResponse>?>? mesh,

  /// Provisioning state of the ManagedNetwork resource.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the spokes group IDs
  final pulumi.Input<List<ResourceIdResponse>?>? spokes,

  /// Gets or sets the connectivity type of a network structure policy
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'hub':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceIdResponse,
            Map<String, dynamic>
          >(hub, (value) => value.toMap()),
      'mesh':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceIdResponse>,
            List<Map<String, dynamic>>
          >(
            mesh,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'spokes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceIdResponse>,
            List<Map<String, dynamic>>
          >(
            spokes,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      hub: pulumi.decodeOptionalObjectInput(
        map['hub'],
        ResourceIdResponse.fromMap,
      ),
      mesh: pulumi.decodeOptionalInput(
        map['mesh'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      spokes: pulumi.decodeOptionalInput(
        map['spokes'],
        (value) => pulumi.decodeObjectList(value, ResourceIdResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
