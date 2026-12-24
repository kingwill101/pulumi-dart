// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDataSourceReference.
class const GetDataSourceReferenceResult({
  final String? backupConfigState,
  final int? backupCount,
  final String? dataSource,
  final String? dataSourceReferenceId,
  final String? gcpResourceName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? lastBackupState,
  final String? lastSuccessfulBackupTime,
  final String? location,
  final String? name,
  final String? project,
  final String? resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupConfigState': ?backupConfigState,
      'backupCount': ?backupCount,
      'dataSource': ?dataSource,
      'dataSourceReferenceId': ?dataSourceReferenceId,
      'gcpResourceName': ?gcpResourceName,
      'id': ?id,
      'lastBackupState': ?lastBackupState,
      'lastSuccessfulBackupTime': ?lastSuccessfulBackupTime,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'resourceType': ?resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupConfigState: pulumi.decodeOptional(
        map['backupConfigState'],
        pulumi.decodeString,
      ),
      backupCount: pulumi.decodeOptional(map['backupCount'], pulumi.decodeInt),
      dataSource: pulumi.decodeOptional(map['dataSource'], pulumi.decodeString),
      dataSourceReferenceId: pulumi.decodeOptional(
        map['dataSourceReferenceId'],
        pulumi.decodeString,
      ),
      gcpResourceName: pulumi.decodeOptional(
        map['gcpResourceName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastBackupState: pulumi.decodeOptional(
        map['lastBackupState'],
        pulumi.decodeString,
      ),
      lastSuccessfulBackupTime: pulumi.decodeOptional(
        map['lastSuccessfulBackupTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      resourceType: pulumi.decodeOptional(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
