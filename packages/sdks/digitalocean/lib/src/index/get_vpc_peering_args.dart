// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_vpc_peering_get_vpc_peering_args_doc}
/// Arguments for getVpcPeering.
/// {@endtemplate}
/// {@macro pulumi_index_get_vpc_peering_get_vpc_peering_args_doc}
class const GetVpcPeeringArgs({
  /// The unique identifier of an existing VPC Peering.
  final pulumi.Input<String?>? id,

  /// The name of an existing VPC Peering.
  final pulumi.Input<String?>? name,

  /// The list of VPC IDs involved in the peering.
  final pulumi.Input<List<String>?>? vpcIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name, 'vpcIds': ?vpcIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      vpcIds: pulumi.decodeOptionalInput(
        map['vpcIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
