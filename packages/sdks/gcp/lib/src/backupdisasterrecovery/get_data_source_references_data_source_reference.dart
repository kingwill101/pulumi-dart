// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSourceReferencesDataSourceReference({
  /// The state of the backup config for the data source.
  required final pulumi.Input<String> backupConfigState,

  /// The number of backups for the data source.
  required final pulumi.Input<int> backupCount,

  /// The underlying data source resource.
  required final pulumi.Input<String> dataSource,

  /// The GCP resource name for the data source.
  required final pulumi.Input<String> gcpResourceName,

  /// The state of the last backup.
  required final pulumi.Input<String> lastBackupState,

  /// The last time a successful backup was made.
  required final pulumi.Input<String> lastSuccessfulBackupTime,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupConfigState': backupConfigState,
      'backupCount': backupCount,
      'dataSource': dataSource,
      'gcpResourceName': gcpResourceName,
      'lastBackupState': lastBackupState,
      'lastSuccessfulBackupTime': lastSuccessfulBackupTime,
      'name': name,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupConfigState: pulumi.decodeInput(
        map['backupConfigState'],
        pulumi.decodeString,
      ),
      backupCount: pulumi.decodeInput(map['backupCount'], pulumi.decodeInt),
      dataSource: pulumi.decodeInput(map['dataSource'], pulumi.decodeString),
      gcpResourceName: pulumi.decodeInput(
        map['gcpResourceName'],
        pulumi.decodeString,
      ),
      lastBackupState: pulumi.decodeInput(
        map['lastBackupState'],
        pulumi.decodeString,
      ),
      lastSuccessfulBackupTime: pulumi.decodeInput(
        map['lastSuccessfulBackupTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
