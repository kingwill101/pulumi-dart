// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVpcConnection.
class const GetVpcConnectionResult({
  final String? arn,

  /// Authentication type for the client VPC Connection.
  final String? authentication,

  /// List of subnets in the client VPC.
  final List<String>? clientSubnets,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Security groups attached to the ENIs for the broker nodes.
  final List<String>? securityGroups,

  /// Map of key-value pairs assigned to the VPC Connection.
  final Map<String, String>? tags,

  /// ARN of the cluster.
  final String? targetClusterArn,

  /// VPC ID of the remote client.
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authentication': ?authentication,
      'clientSubnets': ?clientSubnets,
      'id': ?id,
      'region': ?region,
      'securityGroups': ?securityGroups,
      'tags': ?tags,
      'targetClusterArn': ?targetClusterArn,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authentication: pulumi.decodeOptional(
        map['authentication'],
        pulumi.decodeString,
      ),
      clientSubnets: pulumi.decodeOptional(
        map['clientSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroups: pulumi.decodeOptional(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetClusterArn: pulumi.decodeOptional(
        map['targetClusterArn'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
