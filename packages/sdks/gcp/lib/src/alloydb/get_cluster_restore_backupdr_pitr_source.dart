// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterRestoreBackupdrPitrSource({
  /// The name of the BackupDR data source that this cluster is restore from. It must be of the format "projects/[PROJECT]/locations/[LOCATION]/backupVaults/[VAULT_ID]/dataSources/[DATASOURCE_ID]"
  required final pulumi.Input<String> dataSource,

  /// The point in time that this cluster is restored to, in RFC 3339 format.
  required final pulumi.Input<String> pointInTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSource': dataSource,
      'pointInTime': pointInTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSource: pulumi.decodeInput(map['dataSource'], pulumi.decodeString),
      pointInTime: pulumi.decodeInput(map['pointInTime'], pulumi.decodeString),
    );
  }
}
