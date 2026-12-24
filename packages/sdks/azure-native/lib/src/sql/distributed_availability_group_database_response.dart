// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_info_response.dart';

/// Database specific information
class const DistributedAvailabilityGroupDatabaseResponse({
  /// Link connected state
  required final pulumi.Input<String> connectedState,

  /// The name of the database in link
  final pulumi.Input<String?>? databaseName,

  /// Redo lag when Managed Instance link side is primary
  required final pulumi.Input<int> instanceRedoReplicationLagSeconds,

  /// Managed instance replica id
  required final pulumi.Input<String> instanceReplicaId,

  /// Replication lag when Managed Instance link side is primary
  required final pulumi.Input<int> instanceSendReplicationLagSeconds,

  /// Last backup LSN
  required final pulumi.Input<String> lastBackupLsn,

  /// Last backup LSN time
  required final pulumi.Input<String> lastBackupTime,

  /// Last commit LSN
  required final pulumi.Input<String> lastCommitLsn,

  /// Last commit LSN time
  required final pulumi.Input<String> lastCommitTime,

  /// Last hardened LSN
  required final pulumi.Input<String> lastHardenedLsn,

  /// Last hardened LSN time
  required final pulumi.Input<String> lastHardenedTime,

  /// Last received LSN
  required final pulumi.Input<String> lastReceivedLsn,

  /// Last received LSN time
  required final pulumi.Input<String> lastReceivedTime,

  /// Last sent LSN
  required final pulumi.Input<String> lastSentLsn,

  /// Last sent LSN time
  required final pulumi.Input<String> lastSentTime,

  /// The most recent link connection error description
  required final pulumi.Input<String> mostRecentLinkError,

  /// SQL server certificate validity
  required final pulumi.Input<CertificateInfoResponse> partnerAuthCertValidity,

  /// SQL server replica id
  required final pulumi.Input<String> partnerReplicaId,

  /// Current link state
  required final pulumi.Input<String> replicaState,

  /// Seeding progress
  required final pulumi.Input<String> seedingProgress,

  /// Link health state
  required final pulumi.Input<String> synchronizationHealth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedState': connectedState,
      'databaseName': ?databaseName,
      'instanceRedoReplicationLagSeconds': instanceRedoReplicationLagSeconds,
      'instanceReplicaId': instanceReplicaId,
      'instanceSendReplicationLagSeconds': instanceSendReplicationLagSeconds,
      'lastBackupLsn': lastBackupLsn,
      'lastBackupTime': lastBackupTime,
      'lastCommitLsn': lastCommitLsn,
      'lastCommitTime': lastCommitTime,
      'lastHardenedLsn': lastHardenedLsn,
      'lastHardenedTime': lastHardenedTime,
      'lastReceivedLsn': lastReceivedLsn,
      'lastReceivedTime': lastReceivedTime,
      'lastSentLsn': lastSentLsn,
      'lastSentTime': lastSentTime,
      'mostRecentLinkError': mostRecentLinkError,
      'partnerAuthCertValidity':
          pulumi.Input.mapInputValue<
            CertificateInfoResponse,
            Map<String, dynamic>
          >(partnerAuthCertValidity, (value) => value.toMap()),
      'partnerReplicaId': partnerReplicaId,
      'replicaState': replicaState,
      'seedingProgress': seedingProgress,
      'synchronizationHealth': synchronizationHealth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedState: pulumi.decodeInput(
        map['connectedState'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      instanceRedoReplicationLagSeconds: pulumi.decodeInput(
        map['instanceRedoReplicationLagSeconds'],
        pulumi.decodeInt,
      ),
      instanceReplicaId: pulumi.decodeInput(
        map['instanceReplicaId'],
        pulumi.decodeString,
      ),
      instanceSendReplicationLagSeconds: pulumi.decodeInput(
        map['instanceSendReplicationLagSeconds'],
        pulumi.decodeInt,
      ),
      lastBackupLsn: pulumi.decodeInput(
        map['lastBackupLsn'],
        pulumi.decodeString,
      ),
      lastBackupTime: pulumi.decodeInput(
        map['lastBackupTime'],
        pulumi.decodeString,
      ),
      lastCommitLsn: pulumi.decodeInput(
        map['lastCommitLsn'],
        pulumi.decodeString,
      ),
      lastCommitTime: pulumi.decodeInput(
        map['lastCommitTime'],
        pulumi.decodeString,
      ),
      lastHardenedLsn: pulumi.decodeInput(
        map['lastHardenedLsn'],
        pulumi.decodeString,
      ),
      lastHardenedTime: pulumi.decodeInput(
        map['lastHardenedTime'],
        pulumi.decodeString,
      ),
      lastReceivedLsn: pulumi.decodeInput(
        map['lastReceivedLsn'],
        pulumi.decodeString,
      ),
      lastReceivedTime: pulumi.decodeInput(
        map['lastReceivedTime'],
        pulumi.decodeString,
      ),
      lastSentLsn: pulumi.decodeInput(map['lastSentLsn'], pulumi.decodeString),
      lastSentTime: pulumi.decodeInput(
        map['lastSentTime'],
        pulumi.decodeString,
      ),
      mostRecentLinkError: pulumi.decodeInput(
        map['mostRecentLinkError'],
        pulumi.decodeString,
      ),
      partnerAuthCertValidity: pulumi.decodeObjectInput(
        map['partnerAuthCertValidity'],
        CertificateInfoResponse.fromMap,
      ),
      partnerReplicaId: pulumi.decodeInput(
        map['partnerReplicaId'],
        pulumi.decodeString,
      ),
      replicaState: pulumi.decodeInput(
        map['replicaState'],
        pulumi.decodeString,
      ),
      seedingProgress: pulumi.decodeInput(
        map['seedingProgress'],
        pulumi.decodeString,
      ),
      synchronizationHealth: pulumi.decodeInput(
        map['synchronizationHealth'],
        pulumi.decodeString,
      ),
    );
  }
}
