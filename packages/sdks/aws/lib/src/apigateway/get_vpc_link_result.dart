// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVpcLink.
class const GetVpcLinkResult({
  /// ARN of the VPC Link.
  final String? arn,

  /// Description of the VPC link.
  final String? description,

  /// Set to the ID of the found API Gateway VPC Link.
  final String? id,
  final String? name,
  final String? region,

  /// Status of the VPC link.
  final String? status,

  /// Status message of the VPC link.
  final String? statusMessage,

  /// Key-value map of resource tags
  final Map<String, String>? tags,

  /// List of network load balancer arns in the VPC targeted by the VPC link. Currently AWS only supports 1 target.
  final List<String>? targetArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'tags': ?tags,
      'targetArns': ?targetArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetArns: pulumi.decodeOptional(
        map['targetArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
