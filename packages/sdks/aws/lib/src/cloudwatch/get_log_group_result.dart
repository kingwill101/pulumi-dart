// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLogGroup.
class const GetLogGroupResult({
  /// ARN of the CloudWatch log group. Any `:*` suffix added by the API, denoting all CloudWatch Log Streams under the CloudWatch Log Group, is removed for greater compatibility with other AWS services that do not accept the suffix.
  final String? arn,

  /// Creation time of the log group, expressed as the number of milliseconds after Jan 1, 1970 00:00:00 UTC.
  final int? creationTime,

  /// Boolean to indicate whether deletion protection is enabled.
  final bool? deletionProtectionEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN of the KMS Key to use when encrypting log data.
  final String? kmsKeyId,

  /// The log class of the log group.
  final String? logGroupClass,
  final String? name,
  final String? region,

  /// Number of days log events retained in the specified log group.
  final int? retentionInDays,

  /// Map of tags to assign to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'logGroupClass': ?logGroupClass,
      'name': ?name,
      'region': ?region,
      'retentionInDays': ?retentionInDays,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeInt,
      ),
      deletionProtectionEnabled: pulumi.decodeOptional(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      logGroupClass: pulumi.decodeOptional(
        map['logGroupClass'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      retentionInDays: pulumi.decodeOptional(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
