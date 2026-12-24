// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_response_metastore_v1alpha.dart';

/// Result data returned by getBackup.
class const GetBackupMetastoreV1alphaResult({
  /// The time when the backup was started.
  final String? createTime,

  /// The description of the backup.
  final String? description,

  /// The time when the backup finished creating.
  final String? endTime,

  /// Immutable. The relative resource name of the backup, in the following form:projects/{project_number}/locations/{location_id}/services/{service_id}/backups/{backup_id}
  final String? name,

  /// Services that are restoring from the backup.
  final List<String>? restoringServices,

  /// The revision of the service at the time of backup.
  final ServiceResponseMetastoreV1alpha? serviceRevision,

  /// The current state of the backup.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'endTime': ?endTime,
      'name': ?name,
      'restoringServices': ?restoringServices,
      'serviceRevision': ?serviceRevision?.toMap(),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      restoringServices: pulumi.decodeOptional(
        map['restoringServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceRevision: pulumi.decodeNullableObject(
        map['serviceRevision'],
        ServiceResponseMetastoreV1alpha.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
