// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWebAcl.
class const GetWebAclResult({
  /// ARN of the entity.
  final String? arn,

  /// Description of the WebACL that helps with identification.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,
  final String? resourceArn,
  final String? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'resourceArn': ?resourceArn,
      'scope': ?scope,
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
      resourceArn: pulumi.decodeOptional(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
    );
  }
}
