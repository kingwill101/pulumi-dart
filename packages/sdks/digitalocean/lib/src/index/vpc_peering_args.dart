// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_vpc_peering_vpc_peering_args_doc}
/// The set of arguments for VpcPeering.
/// {@endtemplate}
/// {@macro pulumi_index_vpc_peering_vpc_peering_args_doc}
class const VpcPeeringArgs({
  /// A name for the VPC Peering. Must be unique and contain alphanumeric characters, dashes, and periods only.
  final pulumi.Input<String?>? name,

  /// A set of two VPC IDs to be peered.
  required final pulumi.Input<List<String>> vpcIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'vpcIds': vpcIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      vpcIds: pulumi.decodeInput(
        map['vpcIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
