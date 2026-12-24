// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBackupShortTermRetentionPolicy.
class const GetBackupShortTermRetentionPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The differential backup interval in hours. This is how many interval hours between each differential backup will be supported. This is only applicable to live databases but not dropped databases.
  final int? diffBackupIntervalInHours,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// The backup retention period in days. This is how many days Point-in-Time Restore will be supported.
  final int? retentionDays,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'diffBackupIntervalInHours': ?diffBackupIntervalInHours,
      'id': ?id,
      'name': ?name,
      'retentionDays': ?retentionDays,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      diffBackupIntervalInHours: pulumi.decodeOptional(
        map['diffBackupIntervalInHours'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      retentionDays: pulumi.decodeOptional(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
