// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReplicationSubnetGroup.
class const GetReplicationSubnetGroupResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final String? replicationSubnetGroupArn,

  /// Description for the subnet group.
  final String? replicationSubnetGroupDescription,
  final String? replicationSubnetGroupId,
  final String? subnetGroupStatus,

  /// List of at least 2 EC2 subnet IDs for the subnet group. The subnets must cover at least 2 availability zones.
  final List<String>? subnetIds,
  final Map<String, String>? tags,

  /// The ID of the VPC the subnet group is in.
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'region': ?region,
      'replicationSubnetGroupArn': ?replicationSubnetGroupArn,
      'replicationSubnetGroupDescription': ?replicationSubnetGroupDescription,
      'replicationSubnetGroupId': ?replicationSubnetGroupId,
      'subnetGroupStatus': ?subnetGroupStatus,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicationSubnetGroupArn: pulumi.decodeOptional(
        map['replicationSubnetGroupArn'],
        pulumi.decodeString,
      ),
      replicationSubnetGroupDescription: pulumi.decodeOptional(
        map['replicationSubnetGroupDescription'],
        pulumi.decodeString,
      ),
      replicationSubnetGroupId: pulumi.decodeOptional(
        map['replicationSubnetGroupId'],
        pulumi.decodeString,
      ),
      subnetGroupStatus: pulumi.decodeOptional(
        map['subnetGroupStatus'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
