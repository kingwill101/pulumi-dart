// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getArn.
class const GetArnResult({
  /// The [ID](https://docs.aws.amazon.com/general/latest/gr/acct-identifiers.html) of the AWS account that owns the resource, without the hyphens.
  final String? account,
  final String? arn,
  final String? id,

  /// Partition that the resource is in.
  final String? partition,

  /// Region the resource resides in.
  /// Note that the ARNs for some resources do not include a Region, so this component might be omitted.
  final String? region,

  /// Content of this part of the ARN varies by service.
  /// It often includes an indicator of the type of resource—for example, an IAM user or Amazon RDS database —followed by a slash (/) or a colon (:), followed by the resource name itself.
  final String? resource,

  /// The [service namespace](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#genref-aws-service-namespaces) that identifies the AWS product.
  final String? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': ?account,
      'arn': ?arn,
      'id': ?id,
      'partition': ?partition,
      'region': ?region,
      'resource': ?resource,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeOptional(map['account'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      partition: pulumi.decodeOptional(map['partition'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resource: pulumi.decodeOptional(map['resource'], pulumi.decodeString),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
    );
  }
}
