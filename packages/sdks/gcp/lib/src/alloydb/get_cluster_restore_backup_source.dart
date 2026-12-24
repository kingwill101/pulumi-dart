// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterRestoreBackupSource({
  /// The name of the backup that this cluster is restored from.
  required final pulumi.Input<String> backupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'backupName': backupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupName: pulumi.decodeInput(map['backupName'], pulumi.decodeString),
    );
  }
}
