// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterRestoreBackupdrBackupSource({
  /// The name of the BackupDR backup that this cluster is restored from. It must be of the format "projects/[PROJECT]/locations/[LOCATION]/backupVaults/[VAULT_ID]/dataSources/[DATASOURCE_ID]/backups/[BACKUP_ID]"
  required final pulumi.Input<String> backup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'backup': backup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(backup: pulumi.decodeInput(map['backup'], pulumi.decodeString));
  }
}
