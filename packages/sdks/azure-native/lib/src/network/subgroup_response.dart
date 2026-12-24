// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// A subgroup in an interconnect group.
class const SubgroupResponse({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The reference to an interconnect block resource.
  required final pulumi.Input<SubResourceResponse> interconnectBlock,

  /// The unique identifier of the subgroup.
  required final pulumi.Input<String> internalSubgroupId,

  /// Name of the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the subgroup.
  required final pulumi.Input<String> provisioningState,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// A list of virtual machine references.
  required final pulumi.Input<List<SubResourceResponse>> virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'interconnectBlock':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            interconnectBlock,
            (value) => value.toMap(),
          ),
      'internalSubgroupId': internalSubgroupId,
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
      'virtualMachines':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            virtualMachines,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      interconnectBlock: pulumi.decodeObjectInput(
        map['interconnectBlock'],
        SubResourceResponse.fromMap,
      ),
      internalSubgroupId: pulumi.decodeInput(
        map['internalSubgroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualMachines: pulumi.decodeInput(
        map['virtualMachines'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
    );
  }
}
