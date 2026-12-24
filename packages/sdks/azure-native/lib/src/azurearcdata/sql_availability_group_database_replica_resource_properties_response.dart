// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of Arc Sql availability group database replica resource
class const SqlAvailabilityGroupDatabaseReplicaResourcePropertiesResponse({
  /// the database name.
  final pulumi.Input<String?>? databaseName,

  /// Description of the database state of the availability replica.
  required final pulumi.Input<String> databaseStateDescription,

  /// Whether this replica is transaction committer.
  required final pulumi.Input<bool> isCommitParticipant,

  /// Whether the availability database is local.
  required final pulumi.Input<bool> isLocal,

  /// Returns 1 if the replica is primary, or 0 if it is a secondary replica.
  required final pulumi.Input<bool> isPrimaryReplica,

  /// Whether this data movement is suspended.
  required final pulumi.Input<bool> isSuspended,

  /// the database replica name.
  required final pulumi.Input<String> replicaName,

  /// Description of the database suspended state reason.
  required final pulumi.Input<String> suspendReasonDescription,

  /// Description of the health of database.
  required final pulumi.Input<String> synchronizationHealthDescription,

  /// Description of the data-movement state.
  required final pulumi.Input<String> synchronizationStateDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'databaseStateDescription': databaseStateDescription,
      'isCommitParticipant': isCommitParticipant,
      'isLocal': isLocal,
      'isPrimaryReplica': isPrimaryReplica,
      'isSuspended': isSuspended,
      'replicaName': replicaName,
      'suspendReasonDescription': suspendReasonDescription,
      'synchronizationHealthDescription': synchronizationHealthDescription,
      'synchronizationStateDescription': synchronizationStateDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      databaseStateDescription: pulumi.decodeInput(
        map['databaseStateDescription'],
        pulumi.decodeString,
      ),
      isCommitParticipant: pulumi.decodeInput(
        map['isCommitParticipant'],
        pulumi.decodeBool,
      ),
      isLocal: pulumi.decodeInput(map['isLocal'], pulumi.decodeBool),
      isPrimaryReplica: pulumi.decodeInput(
        map['isPrimaryReplica'],
        pulumi.decodeBool,
      ),
      isSuspended: pulumi.decodeInput(map['isSuspended'], pulumi.decodeBool),
      replicaName: pulumi.decodeInput(map['replicaName'], pulumi.decodeString),
      suspendReasonDescription: pulumi.decodeInput(
        map['suspendReasonDescription'],
        pulumi.decodeString,
      ),
      synchronizationHealthDescription: pulumi.decodeInput(
        map['synchronizationHealthDescription'],
        pulumi.decodeString,
      ),
      synchronizationStateDescription: pulumi.decodeInput(
        map['synchronizationStateDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
