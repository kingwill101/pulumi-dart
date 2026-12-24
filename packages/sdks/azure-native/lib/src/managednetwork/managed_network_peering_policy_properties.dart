// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_id.dart';

/// Properties of a Managed Network Peering Policy
class const ManagedNetworkPeeringPolicyProperties({
  /// Gets or sets the hub virtual network ID
  final pulumi.Input<ResourceId?>? hub,

  /// Gets or sets the mesh group IDs
  final pulumi.Input<List<ResourceId>?>? mesh,

  /// Gets or sets the spokes group IDs
  final pulumi.Input<List<ResourceId>?>? spokes,

  /// Gets or sets the connectivity type of a network structure policy
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hub':
          ?pulumi.Input.mapOptionalInputValue<ResourceId, Map<String, dynamic>>(
            hub,
            (value) => value.toMap(),
          ),
      'mesh':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceId>,
            List<Map<String, dynamic>>
          >(
            mesh,
            (value) =>
                pulumi.Input.encodeList<ResourceId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'spokes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceId>,
            List<Map<String, dynamic>>
          >(
            spokes,
            (value) =>
                pulumi.Input.encodeList<ResourceId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hub: pulumi.decodeOptionalObjectInput(map['hub'], ResourceId.fromMap),
      mesh: pulumi.decodeOptionalInput(
        map['mesh'],
        (value) => pulumi.decodeObjectList(value, ResourceId.fromMap),
      ),
      spokes: pulumi.decodeOptionalInput(
        map['spokes'],
        (value) => pulumi.decodeObjectList(value, ResourceId.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
