// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_availability_group_static_iplistener_properties_response.dart';

/// The specifications of the availability group state
class const AvailabilityGroupInfoResponse({
  /// Preferred location for performing backups on the availability databases in this availability group.
  required final pulumi.Input<String> automatedBackupPreferenceDescription,

  /// Specifies whether this is a basic availability group.
  final pulumi.Input<bool?>? basicFeatures,

  /// SQL Server availability group cluster type description
  required final pulumi.Input<String> clusterTypeDescription,

  /// Specifies whether the availability group supports failover for database health conditions.
  final pulumi.Input<bool?>? dbFailover,

  /// Specifies whether DTC support has been enabled for this availability group.
  final pulumi.Input<bool?>? dtcSupport,

  /// User-defined failure condition level under which an automatic failover must be triggered.
  final pulumi.Input<int?>? failureConditionLevel,

  /// Wait time (in milliseconds) for the sp_server_diagnostics system stored procedure to return server-health information, before the server instance is assumed to be slow or not responding.
  final pulumi.Input<int?>? healthCheckTimeout,

  /// SQL Server availability group contained system databases.
  final pulumi.Input<bool?>? isContained,

  /// Specifies whether this is a distributed availability group.
  final pulumi.Input<bool?>? isDistributed,

  /// The listener for the sql server availability group
  final pulumi.Input<SqlAvailabilityGroupStaticIPListenerPropertiesResponse?>?
  listener,

  /// Indicates the recovery health of the primary replica.
  required final pulumi.Input<String> primaryRecoveryHealthDescription,

  /// Name of the server instance that is hosting the current primary replica.
  required final pulumi.Input<String> primaryReplica,
  required final pulumi.Input<String> replicationPartnerType,

  /// The number of secondary replicas that must be in a synchronized state for a commit to complete.
  final pulumi.Input<int?>? requiredSynchronizedSecondariesToCommit,

  /// Indicates the recovery health of a secondary replica.
  required final pulumi.Input<String> secondaryRecoveryHealthDescription,

  /// Reflects a roll-up of the synchronization health of all availability replicas in the availability group.
  required final pulumi.Input<String> synchronizationHealthDescription,

  /// SQL Server availability group current version.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatedBackupPreferenceDescription':
          automatedBackupPreferenceDescription,
      'basicFeatures': ?basicFeatures,
      'clusterTypeDescription': clusterTypeDescription,
      'dbFailover': ?dbFailover,
      'dtcSupport': ?dtcSupport,
      'failureConditionLevel': ?failureConditionLevel,
      'healthCheckTimeout': ?healthCheckTimeout,
      'isContained': ?isContained,
      'isDistributed': ?isDistributed,
      'listener':
          ?pulumi.Input.mapOptionalInputValue<
            SqlAvailabilityGroupStaticIPListenerPropertiesResponse,
            Map<String, dynamic>
          >(listener, (value) => value.toMap()),
      'primaryRecoveryHealthDescription': primaryRecoveryHealthDescription,
      'primaryReplica': primaryReplica,
      'replicationPartnerType': replicationPartnerType,
      'requiredSynchronizedSecondariesToCommit':
          ?requiredSynchronizedSecondariesToCommit,
      'secondaryRecoveryHealthDescription': secondaryRecoveryHealthDescription,
      'synchronizationHealthDescription': synchronizationHealthDescription,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatedBackupPreferenceDescription: pulumi.decodeInput(
        map['automatedBackupPreferenceDescription'],
        pulumi.decodeString,
      ),
      basicFeatures: pulumi.decodeOptionalInput(
        map['basicFeatures'],
        pulumi.decodeBool,
      ),
      clusterTypeDescription: pulumi.decodeInput(
        map['clusterTypeDescription'],
        pulumi.decodeString,
      ),
      dbFailover: pulumi.decodeOptionalInput(
        map['dbFailover'],
        pulumi.decodeBool,
      ),
      dtcSupport: pulumi.decodeOptionalInput(
        map['dtcSupport'],
        pulumi.decodeBool,
      ),
      failureConditionLevel: pulumi.decodeOptionalInput(
        map['failureConditionLevel'],
        pulumi.decodeInt,
      ),
      healthCheckTimeout: pulumi.decodeOptionalInput(
        map['healthCheckTimeout'],
        pulumi.decodeInt,
      ),
      isContained: pulumi.decodeOptionalInput(
        map['isContained'],
        pulumi.decodeBool,
      ),
      isDistributed: pulumi.decodeOptionalInput(
        map['isDistributed'],
        pulumi.decodeBool,
      ),
      listener: pulumi.decodeOptionalObjectInput(
        map['listener'],
        SqlAvailabilityGroupStaticIPListenerPropertiesResponse.fromMap,
      ),
      primaryRecoveryHealthDescription: pulumi.decodeInput(
        map['primaryRecoveryHealthDescription'],
        pulumi.decodeString,
      ),
      primaryReplica: pulumi.decodeInput(
        map['primaryReplica'],
        pulumi.decodeString,
      ),
      replicationPartnerType: pulumi.decodeInput(
        map['replicationPartnerType'],
        pulumi.decodeString,
      ),
      requiredSynchronizedSecondariesToCommit: pulumi.decodeOptionalInput(
        map['requiredSynchronizedSecondariesToCommit'],
        pulumi.decodeInt,
      ),
      secondaryRecoveryHealthDescription: pulumi.decodeInput(
        map['secondaryRecoveryHealthDescription'],
        pulumi.decodeString,
      ),
      synchronizationHealthDescription: pulumi.decodeInput(
        map['synchronizationHealthDescription'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
