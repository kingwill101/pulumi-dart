// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSelection.
class const GetSelectionResult({
  /// ARN of the IAM role that AWS Backup uses to authenticate when restoring and backing up the target resource. See the [AWS Backup Developer Guide](https://docs.aws.amazon.com/aws-backup/latest/devguide/access-control.html#managed-policies) for additional information about using AWS managed policies or creating custom policies attached to the IAM role.
  final String? iamRoleArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Display name of a resource selection document.
  final String? name,
  final String? planId,
  final String? region,

  /// Array of strings that either contain ARNs or match patterns of resources to assign to a backup plan.
  final List<String>? resources,
  final String? selectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamRoleArn': ?iamRoleArn,
      'id': ?id,
      'name': ?name,
      'planId': ?planId,
      'region': ?region,
      'resources': ?resources,
      'selectionId': ?selectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamRoleArn: pulumi.decodeOptional(map['iamRoleArn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      planId: pulumi.decodeOptional(map['planId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selectionId: pulumi.decodeOptional(
        map['selectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
