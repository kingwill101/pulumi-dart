// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'critical_job_history_details_response.dart';
import 'current_job_details_response.dart';
import 'health_error_response.dart';
import 'vmware_cbt_migration_details_response.dart';

/// Migration item properties.
class const MigrationItemPropertiesResponse({
  /// The allowed operations on the migration item based on the current migration state of the item.
  required final pulumi.Input<List<String>> allowedOperations,

  /// The critical past job details.
  required final pulumi.Input<List<CriticalJobHistoryDetailsResponse>>
  criticalJobHistory,

  /// The current job details.
  required final pulumi.Input<CurrentJobDetailsResponse> currentJob,

  /// The correlation Id for events associated with this migration item.
  required final pulumi.Input<String> eventCorrelationId,

  /// The consolidated health.
  required final pulumi.Input<String> health,

  /// The list of health errors.
  required final pulumi.Input<List<HealthErrorResponse>> healthErrors,

  /// The status of the last migration.
  required final pulumi.Input<String> lastMigrationStatus,

  /// The last migration time.
  required final pulumi.Input<String> lastMigrationTime,

  /// The status of the last test migration.
  required final pulumi.Input<String> lastTestMigrationStatus,

  /// The last test migration time.
  required final pulumi.Input<String> lastTestMigrationTime,

  /// The on-premise virtual machine name.
  required final pulumi.Input<String> machineName,

  /// The migration status.
  required final pulumi.Input<String> migrationState,

  /// The migration state description.
  required final pulumi.Input<String> migrationStateDescription,

  /// The name of policy governing this item.
  required final pulumi.Input<String> policyFriendlyName,

  /// The ARM Id of policy governing this item.
  required final pulumi.Input<String> policyId,

  /// The migration provider custom settings.
  final pulumi.Input<VMwareCbtMigrationDetailsResponse?>?
  providerSpecificDetails,

  /// The recovery services provider ARM Id.
  required final pulumi.Input<String> recoveryServicesProviderId,

  /// The replication status.
  required final pulumi.Input<String> replicationStatus,

  /// The test migrate state.
  required final pulumi.Input<String> testMigrateState,

  /// The test migrate state description.
  required final pulumi.Input<String> testMigrateStateDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOperations': allowedOperations,
      'criticalJobHistory':
          pulumi.Input.mapInputValue<
            List<CriticalJobHistoryDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            criticalJobHistory,
            (value) =>
                pulumi.Input.encodeList<
                  CriticalJobHistoryDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'currentJob':
          pulumi.Input.mapInputValue<
            CurrentJobDetailsResponse,
            Map<String, dynamic>
          >(currentJob, (value) => value.toMap()),
      'eventCorrelationId': eventCorrelationId,
      'health': health,
      'healthErrors':
          pulumi.Input.mapInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastMigrationStatus': lastMigrationStatus,
      'lastMigrationTime': lastMigrationTime,
      'lastTestMigrationStatus': lastTestMigrationStatus,
      'lastTestMigrationTime': lastTestMigrationTime,
      'machineName': machineName,
      'migrationState': migrationState,
      'migrationStateDescription': migrationStateDescription,
      'policyFriendlyName': policyFriendlyName,
      'policyId': policyId,
      'providerSpecificDetails':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareCbtMigrationDetailsResponse,
            Map<String, dynamic>
          >(providerSpecificDetails, (value) => value.toMap()),
      'recoveryServicesProviderId': recoveryServicesProviderId,
      'replicationStatus': replicationStatus,
      'testMigrateState': testMigrateState,
      'testMigrateStateDescription': testMigrateStateDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOperations: pulumi.decodeInput(
        map['allowedOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      criticalJobHistory: pulumi.decodeInput(
        map['criticalJobHistory'],
        (value) => pulumi.decodeObjectList(
          value,
          CriticalJobHistoryDetailsResponse.fromMap,
        ),
      ),
      currentJob: pulumi.decodeObjectInput(
        map['currentJob'],
        CurrentJobDetailsResponse.fromMap,
      ),
      eventCorrelationId: pulumi.decodeInput(
        map['eventCorrelationId'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      healthErrors: pulumi.decodeInput(
        map['healthErrors'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      lastMigrationStatus: pulumi.decodeInput(
        map['lastMigrationStatus'],
        pulumi.decodeString,
      ),
      lastMigrationTime: pulumi.decodeInput(
        map['lastMigrationTime'],
        pulumi.decodeString,
      ),
      lastTestMigrationStatus: pulumi.decodeInput(
        map['lastTestMigrationStatus'],
        pulumi.decodeString,
      ),
      lastTestMigrationTime: pulumi.decodeInput(
        map['lastTestMigrationTime'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      migrationState: pulumi.decodeInput(
        map['migrationState'],
        pulumi.decodeString,
      ),
      migrationStateDescription: pulumi.decodeInput(
        map['migrationStateDescription'],
        pulumi.decodeString,
      ),
      policyFriendlyName: pulumi.decodeInput(
        map['policyFriendlyName'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      providerSpecificDetails: pulumi.decodeOptionalObjectInput(
        map['providerSpecificDetails'],
        VMwareCbtMigrationDetailsResponse.fromMap,
      ),
      recoveryServicesProviderId: pulumi.decodeInput(
        map['recoveryServicesProviderId'],
        pulumi.decodeString,
      ),
      replicationStatus: pulumi.decodeInput(
        map['replicationStatus'],
        pulumi.decodeString,
      ),
      testMigrateState: pulumi.decodeInput(
        map['testMigrateState'],
        pulumi.decodeString,
      ),
      testMigrateStateDescription: pulumi.decodeInput(
        map['testMigrateStateDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
