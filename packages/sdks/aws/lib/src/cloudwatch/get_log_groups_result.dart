// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLogGroups.
class const GetLogGroupsResult({
  /// Set of ARNs of the CloudWatch log groups
  final List<String>? arns,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? logGroupNamePrefix,

  /// Set of names of the CloudWatch log groups
  final List<String>? logGroupNames,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'id': ?id,
      'logGroupNamePrefix': ?logGroupNamePrefix,
      'logGroupNames': ?logGroupNames,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logGroupNamePrefix: pulumi.decodeOptional(
        map['logGroupNamePrefix'],
        pulumi.decodeString,
      ),
      logGroupNames: pulumi.decodeOptional(
        map['logGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
