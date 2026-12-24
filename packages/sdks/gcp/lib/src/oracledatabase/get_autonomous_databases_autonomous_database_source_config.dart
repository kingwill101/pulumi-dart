// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAutonomousDatabasesAutonomousDatabaseSourceConfig({
  /// This field specifies if the replication of automatic backups is enabled when creating a Data Guard.
  required final pulumi.Input<bool> automaticBackupsReplicationEnabled,

  /// The name of the primary Autonomous Database that is used to create a Peer Autonomous Database from a source.
  required final pulumi.Input<String> autonomousDatabase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticBackupsReplicationEnabled': automaticBackupsReplicationEnabled,
      'autonomousDatabase': autonomousDatabase,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticBackupsReplicationEnabled: pulumi.decodeInput(
        map['automaticBackupsReplicationEnabled'],
        pulumi.decodeBool,
      ),
      autonomousDatabase: pulumi.decodeInput(
        map['autonomousDatabase'],
        pulumi.decodeString,
      ),
    );
  }
}
