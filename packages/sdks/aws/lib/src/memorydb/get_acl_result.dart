// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAcl.
class const GetAclResult({
  /// ARN of the ACL.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Minimum engine version supported by the ACL.
  final String? minimumEngineVersion,
  final String? name,
  final String? region,

  /// Map of tags assigned to the ACL.
  final Map<String, String>? tags,

  /// Set of MemoryDB user names included in this ACL.
  final List<String>? userNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'minimumEngineVersion': ?minimumEngineVersion,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'userNames': ?userNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      minimumEngineVersion: pulumi.decodeOptional(
        map['minimumEngineVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userNames: pulumi.decodeOptional(
        map['userNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
