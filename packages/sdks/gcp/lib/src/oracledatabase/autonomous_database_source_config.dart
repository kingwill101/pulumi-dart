// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseSourceConfig({
  /// This field specifies if the replication of automatic backups is enabled when creating a Data Guard.
  final pulumi.Input<bool?>? automaticBackupsReplicationEnabled,

  /// The name of the primary Autonomous Database that is used to create a Peer Autonomous Database from a source.
  final pulumi.Input<String?>? autonomousDatabase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticBackupsReplicationEnabled': ?automaticBackupsReplicationEnabled,
      'autonomousDatabase': ?autonomousDatabase,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticBackupsReplicationEnabled: pulumi.decodeOptionalInput(
        map['automaticBackupsReplicationEnabled'],
        pulumi.decodeBool,
      ),
      autonomousDatabase: pulumi.decodeOptionalInput(
        map['autonomousDatabase'],
        pulumi.decodeString,
      ),
    );
  }
}
