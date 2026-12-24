// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccessEntry.
class const GetAccessEntryResult({
  /// ARN of the Access Entry.
  final String? accessEntryArn,
  final String? clusterName,

  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) that the EKS add-on was created.
  final String? createdAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of string which can optionally specify the Kubernetes groups the user would belong to when creating an access entry.
  final List<String>? kubernetesGroups,

  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) that the EKS add-on was updated.
  final String? modifiedAt,
  final String? principalArn,
  final String? region,
  final Map<String, String>? tags,

  /// (Optional) Key-value map of resource tags, including those inherited from the provider `defaultTags` configuration block.
  final Map<String, String>? tagsAll,

  /// Defaults to STANDARD which provides the standard workflow. EC2_LINUX, EC2_WINDOWS, FARGATE_LINUX types disallow users to input a username or groups, and prevent associations.
  final String? type,

  /// Defaults to principal ARN if user is principal else defaults to assume-role/session-name is role is used.
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEntryArn': ?accessEntryArn,
      'clusterName': ?clusterName,
      'createdAt': ?createdAt,
      'id': ?id,
      'kubernetesGroups': ?kubernetesGroups,
      'modifiedAt': ?modifiedAt,
      'principalArn': ?principalArn,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEntryArn: pulumi.decodeOptional(
        map['accessEntryArn'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kubernetesGroups: pulumi.decodeOptional(
        map['kubernetesGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      principalArn: pulumi.decodeOptional(
        map['principalArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptional(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
