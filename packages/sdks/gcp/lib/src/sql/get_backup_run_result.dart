// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBackupRun.
class const GetBackupRunResult({
  final int? backupId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instance,

  /// Location of the backups.
  final String? location,
  final bool? mostRecent,
  final String? project,

  /// The time the backup operation actually started in UTC timezone in RFC 3339 format, for
  /// example 2012-11-15T16:19:00.094Z.
  final String? startTime,

  /// The status of this run. Refer to [API reference](https://cloud.google.com/sql/docs/mysql/admin-api/rest/v1beta4/backupRuns#SqlBackupRunStatus) for possible status values.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupId': ?backupId,
      'id': ?id,
      'instance': ?instance,
      'location': ?location,
      'mostRecent': ?mostRecent,
      'project': ?project,
      'startTime': ?startTime,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupId: pulumi.decodeOptional(map['backupId'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instance: pulumi.decodeOptional(map['instance'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
