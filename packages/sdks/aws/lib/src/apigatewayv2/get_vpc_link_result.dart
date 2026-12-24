// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVpcLink.
class const GetVpcLinkResult({
  /// ARN of the VPC Link.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// VPC Link Name.
  final String? name,
  final String? region,

  /// List of security groups associated with the VPC Link.
  final List<String>? securityGroupIds,

  /// List of subnets attached to the VPC Link.
  final List<String>? subnetIds,

  /// VPC Link Tags.
  final Map<String, String>? tags,
  final String? vpcLinkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'vpcLinkId': ?vpcLinkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptional(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcLinkId: pulumi.decodeOptional(map['vpcLinkId'], pulumi.decodeString),
    );
  }
}
