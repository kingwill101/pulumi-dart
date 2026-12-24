import 'package:pulumi/pulumi.dart' as pulumi;

import 'apache_tomcat_aksworkload_deployment_model_custom_properties_response.dart';
import 'health_error_model_response.dart';
import 'iisaksworkload_deployment_model_custom_properties_response.dart';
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
  /// Typed view of [customProperties].
  pulumi.Output<
    WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnion?
  >?
  get customPropertiesValue => switch (customProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnion.fromValue(
                value,
              ),
      ),
  };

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

/// Typed variants selected by the 'instanceType' wire property.
sealed class WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnion item => item,
    ApacheTomcatAKSWorkloadDeploymentModelCustomPropertiesResponse item =>
      WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnionAsApacheTomcatAKSWorkloadDeploymentModelCustomPropertiesResponse(
        item,
      ),
    IISAKSWorkloadDeploymentModelCustomPropertiesResponse item =>
      WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnionAsIISAKSWorkloadDeploymentModelCustomPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'ApacheTomcatAKSWorkloadDeploymentModelCustomProperties' =>
      WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnionAsApacheTomcatAKSWorkloadDeploymentModelCustomPropertiesResponse(
        ApacheTomcatAKSWorkloadDeploymentModelCustomPropertiesResponse.fromMap(
          map,
        ),
      ),
    'IISAKSWorkloadDeploymentModelCustomProperties' =>
      WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnionAsIISAKSWorkloadDeploymentModelCustomPropertiesResponse(
        IISAKSWorkloadDeploymentModelCustomPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnion discriminator',
    ),
  };
}

final class const WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnionAsApacheTomcatAKSWorkloadDeploymentModelCustomPropertiesResponse(
  final ApacheTomcatAKSWorkloadDeploymentModelCustomPropertiesResponse value,
) extends WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'ApacheTomcatAKSWorkloadDeploymentModelCustomProperties',
    ...value.toMap(),
  };
}

final class const WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnionAsIISAKSWorkloadDeploymentModelCustomPropertiesResponse(
  final IISAKSWorkloadDeploymentModelCustomPropertiesResponse value,
) extends WorkloadDeploymentModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'IISAKSWorkloadDeploymentModelCustomProperties',
    ...value.toMap(),
  };
}
