// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVpcPeering.
class const GetVpcPeeringResult({
  /// The date and time of when the VPC Peering was created.
  final String? createdAt,

  /// The unique identifier for the VPC Peering.
  final String? id,

  /// The name of the VPC Peering.
  final String? name,

  /// The status of the VPC Peering.
  final String? status,

  /// The list of VPC IDs involved in the peering.
  final List<String>? vpcIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'id': ?id,
      'name': ?name,
      'status': ?status,
      'vpcIds': ?vpcIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      vpcIds: pulumi.decodeOptional(
        map['vpcIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
