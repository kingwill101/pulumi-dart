// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_model_response.dart';
import 'workload_deployment_model_properties_response_current_job.dart';
import 'workload_instance_model_properties_response.dart';

/// Workload deployment model properties.
class const WorkloadDeploymentModelPropertiesResponse({
  /// Gets or sets the allowed scenarios on the workload deployment.
  required final pulumi.Input<List<String>> allowedOperations,

  /// Gets or sets the workload deployment correlation Id.
  required final pulumi.Input<String> correlationId,
  required final pulumi.Input<
    WorkloadDeploymentModelPropertiesResponseCurrentJob
  >
  currentJob,

  /// Workload deployment model custom properties.
  final pulumi.Input<dynamic>? customProperties,

  /// Gets or sets the display name.
  final pulumi.Input<String?>? displayName,

  /// Gets or sets the list of health errors.
  required final pulumi.Input<List<HealthErrorModelResponse>> healthErrors,

  /// Gets or sets the Last successful unplanned migrate time.
  required final pulumi.Input<String> lastSuccessfulMigrateTime,

  /// Gets or sets the Last successful test migrate time.
  required final pulumi.Input<String> lastSuccessfulTestMigrateTime,

  /// Gets or sets the migrate state.
  required final pulumi.Input<String> migrationStatus,

  /// Gets or sets the migrate state description.
  required final pulumi.Input<String> migrationStatusDescription,

  /// Gets or sets the provisioning state of the workload deployment.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the workload deployment status.
  required final pulumi.Input<String> status,

  /// Gets or sets the workload deployment status description.
  required final pulumi.Input<String> statusDescription,

  /// Gets or sets the deployment target platform.
  final pulumi.Input<String?>? targetPlatform,

  /// Gets or sets the test migrate state.
  required final pulumi.Input<String> testMigrationStatus,

  /// Gets or sets the Test migrate state description.
  required final pulumi.Input<String> testMigrationStatusDescription,

  /// Workload instance model properties.
  final pulumi.Input<WorkloadInstanceModelPropertiesResponse?>?
  workloadInstanceProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOperations': allowedOperations,
      'correlationId': correlationId,
      'currentJob':
          pulumi.Input.mapInputValue<
            WorkloadDeploymentModelPropertiesResponseCurrentJob,
            Map<String, dynamic>
          >(currentJob, (value) => value.toMap()),
      'customProperties': ?customProperties,
      'displayName': ?displayName,
      'healthErrors':
          pulumi.Input.mapInputValue<
            List<HealthErrorModelResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorModelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastSuccessfulMigrateTime': lastSuccessfulMigrateTime,
      'lastSuccessfulTestMigrateTime': lastSuccessfulTestMigrateTime,
      'migrationStatus': migrationStatus,
      'migrationStatusDescription': migrationStatusDescription,
      'provisioningState': provisioningState,
      'status': status,
      'statusDescription': statusDescription,
      'targetPlatform': ?targetPlatform,
      'testMigrationStatus': testMigrationStatus,
      'testMigrationStatusDescription': testMigrationStatusDescription,
      'workloadInstanceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadInstanceModelPropertiesResponse,
            Map<String, dynamic>
          >(workloadInstanceProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOperations: pulumi.decodeInput(
        map['allowedOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      currentJob: pulumi.decodeObjectInput(
        map['currentJob'],
        WorkloadDeploymentModelPropertiesResponseCurrentJob.fromMap,
      ),
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => value,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      healthErrors: pulumi.decodeInput(
        map['healthErrors'],
        (value) =>
            pulumi.decodeObjectList(value, HealthErrorModelResponse.fromMap),
      ),
      lastSuccessfulMigrateTime: pulumi.decodeInput(
        map['lastSuccessfulMigrateTime'],
        pulumi.decodeString,
      ),
      lastSuccessfulTestMigrateTime: pulumi.decodeInput(
        map['lastSuccessfulTestMigrateTime'],
        pulumi.decodeString,
      ),
      migrationStatus: pulumi.decodeInput(
        map['migrationStatus'],
        pulumi.decodeString,
      ),
      migrationStatusDescription: pulumi.decodeInput(
        map['migrationStatusDescription'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusDescription: pulumi.decodeInput(
        map['statusDescription'],
        pulumi.decodeString,
      ),
      targetPlatform: pulumi.decodeOptionalInput(
        map['targetPlatform'],
        pulumi.decodeString,
      ),
      testMigrationStatus: pulumi.decodeInput(
        map['testMigrationStatus'],
        pulumi.decodeString,
      ),
      testMigrationStatusDescription: pulumi.decodeInput(
        map['testMigrationStatusDescription'],
        pulumi.decodeString,
      ),
      workloadInstanceProperties: pulumi.decodeOptionalObjectInput(
        map['workloadInstanceProperties'],
        WorkloadInstanceModelPropertiesResponse.fromMap,
      ),
    );
  }
}
