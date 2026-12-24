// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hyper-V Replica Blue specific protection profile details.
class const HyperVReplicaBluePolicyDetailsResponse({
  /// A value indicating the authentication type.
  final pulumi.Input<int?>? allowedAuthenticationType,

  /// A value indicating the application consistent frequency.
  final pulumi.Input<int?>? applicationConsistentSnapshotFrequencyInHours,

  /// A value indicating whether compression has to be enabled.
  final pulumi.Input<String?>? compression,

  /// A value indicating whether IR is online.
  final pulumi.Input<String?>? initialReplicationMethod,

  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'HyperVReplica2012R2'.
  required final pulumi.Input<String> instanceType,

  /// A value indicating the offline IR export path.
  final pulumi.Input<String?>? offlineReplicationExportPath,

  /// A value indicating the offline IR import path.
  final pulumi.Input<String?>? offlineReplicationImportPath,

  /// A value indicating the online IR start time.
  final pulumi.Input<String?>? onlineReplicationStartTime,

  /// A value indicating the number of recovery points.
  final pulumi.Input<int?>? recoveryPoints,

  /// A value indicating whether the VM has to be auto deleted. Supported Values: String.Empty, None, OnRecoveryCloud
  final pulumi.Input<String?>? replicaDeletionOption,

  /// A value indicating the replication interval.
  final pulumi.Input<int?>? replicationFrequencyInSeconds,

  /// A value indicating the recovery HTTPS port.
  final pulumi.Input<int?>? replicationPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAuthenticationType': ?allowedAuthenticationType,
      'applicationConsistentSnapshotFrequencyInHours':
          ?applicationConsistentSnapshotFrequencyInHours,
      'compression': ?compression,
      'initialReplicationMethod': ?initialReplicationMethod,
      'instanceType': instanceType,
      'offlineReplicationExportPath': ?offlineReplicationExportPath,
      'offlineReplicationImportPath': ?offlineReplicationImportPath,
      'onlineReplicationStartTime': ?onlineReplicationStartTime,
      'recoveryPoints': ?recoveryPoints,
      'replicaDeletionOption': ?replicaDeletionOption,
      'replicationFrequencyInSeconds': ?replicationFrequencyInSeconds,
      'replicationPort': ?replicationPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAuthenticationType: pulumi.decodeOptionalInput(
        map['allowedAuthenticationType'],
        pulumi.decodeInt,
      ),
      applicationConsistentSnapshotFrequencyInHours: pulumi.decodeOptionalInput(
        map['applicationConsistentSnapshotFrequencyInHours'],
        pulumi.decodeInt,
      ),
      compression: pulumi.decodeOptionalInput(
        map['compression'],
        pulumi.decodeString,
      ),
      initialReplicationMethod: pulumi.decodeOptionalInput(
        map['initialReplicationMethod'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      offlineReplicationExportPath: pulumi.decodeOptionalInput(
        map['offlineReplicationExportPath'],
        pulumi.decodeString,
      ),
      offlineReplicationImportPath: pulumi.decodeOptionalInput(
        map['offlineReplicationImportPath'],
        pulumi.decodeString,
      ),
      onlineReplicationStartTime: pulumi.decodeOptionalInput(
        map['onlineReplicationStartTime'],
        pulumi.decodeString,
      ),
      recoveryPoints: pulumi.decodeOptionalInput(
        map['recoveryPoints'],
        pulumi.decodeInt,
      ),
      replicaDeletionOption: pulumi.decodeOptionalInput(
        map['replicaDeletionOption'],
        pulumi.decodeString,
      ),
      replicationFrequencyInSeconds: pulumi.decodeOptionalInput(
        map['replicationFrequencyInSeconds'],
        pulumi.decodeInt,
      ),
      replicationPort: pulumi.decodeOptionalInput(
        map['replicationPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
