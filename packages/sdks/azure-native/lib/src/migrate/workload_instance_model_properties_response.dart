import 'package:pulumi/pulumi.dart' as pulumi;

import 'apache_tomcat_workload_instance_model_custom_properties_response.dart';
import 'health_error_model_response.dart';
import 'iisworkload_instance_model_custom_properties_response.dart';
import 'workload_instance_model_properties_response_current_job.dart';

/// Workload instance model properties.
class const WorkloadInstanceModelPropertiesResponse({
  /// Gets or sets the allowed scenarios on the workload instance.
  required final pulumi.Input<List<String>> allowedOperations,
  required final pulumi.Input<WorkloadInstanceModelPropertiesResponseCurrentJob>
  currentJob,

  /// Workload instance model custom properties.
  final pulumi.Input<dynamic>? customProperties,

  /// Gets or sets the display name.
  final pulumi.Input<String?>? displayName,

  /// Gets or sets the list of health errors.
  required final pulumi.Input<List<HealthErrorModelResponse>> healthErrors,

  /// Gets or sets the Last successful replication cycle time.
  required final pulumi.Input<String> lastSuccessfulReplicationCycleTime,

  /// Gets or Sets the master site name.
  final pulumi.Input<String?>? masterSiteName,

  /// Gets or sets the migrate agent id associated with the workload instance.
  final pulumi.Input<String?>? migrateAgentId,

  /// Gets or sets the workload instance name.
  final pulumi.Input<String?>? name,

  /// Gets or sets the provisioning state of the workload instance.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the replication health of the workload instance.
  required final pulumi.Input<String> replicationHealth,

  /// Gets or sets the replication state of the workload instance.
  required final pulumi.Input<String> replicationStatus,

  /// Gets or sets the workload replication state description.
  required final pulumi.Input<String> replicationStatusDescription,

  /// Gets or sets the source name.
  final pulumi.Input<String?>? sourceName,

  /// Gets or sets the source platform.
  final pulumi.Input<String?>? sourcePlatform,
}) {
  /// Typed view of [customProperties].
  pulumi.Output<WorkloadInstanceModelPropertiesResponseCustomPropertiesUnion?>?
  get customPropertiesValue => switch (customProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        WorkloadInstanceModelPropertiesResponseCustomPropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : WorkloadInstanceModelPropertiesResponseCustomPropertiesUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOperations': allowedOperations,
      'currentJob':
          pulumi.Input.mapInputValue<
            WorkloadInstanceModelPropertiesResponseCurrentJob,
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
      'lastSuccessfulReplicationCycleTime': lastSuccessfulReplicationCycleTime,
      'masterSiteName': ?masterSiteName,
      'migrateAgentId': ?migrateAgentId,
      'name': ?name,
      'provisioningState': provisioningState,
      'replicationHealth': replicationHealth,
      'replicationStatus': replicationStatus,
      'replicationStatusDescription': replicationStatusDescription,
      'sourceName': ?sourceName,
      'sourcePlatform': ?sourcePlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOperations: pulumi.decodeInput(
        map['allowedOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      currentJob: pulumi.decodeObjectInput(
        map['currentJob'],
        WorkloadInstanceModelPropertiesResponseCurrentJob.fromMap,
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
      lastSuccessfulReplicationCycleTime: pulumi.decodeInput(
        map['lastSuccessfulReplicationCycleTime'],
        pulumi.decodeString,
      ),
      masterSiteName: pulumi.decodeOptionalInput(
        map['masterSiteName'],
        pulumi.decodeString,
      ),
      migrateAgentId: pulumi.decodeOptionalInput(
        map['migrateAgentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      replicationHealth: pulumi.decodeInput(
        map['replicationHealth'],
        pulumi.decodeString,
      ),
      replicationStatus: pulumi.decodeInput(
        map['replicationStatus'],
        pulumi.decodeString,
      ),
      replicationStatusDescription: pulumi.decodeInput(
        map['replicationStatusDescription'],
        pulumi.decodeString,
      ),
      sourceName: pulumi.decodeOptionalInput(
        map['sourceName'],
        pulumi.decodeString,
      ),
      sourcePlatform: pulumi.decodeOptionalInput(
        map['sourcePlatform'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class WorkloadInstanceModelPropertiesResponseCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WorkloadInstanceModelPropertiesResponseCustomPropertiesUnion item => item,
    ApacheTomcatWorkloadInstanceModelCustomPropertiesResponse item =>
      WorkloadInstanceModelPropertiesResponseCustomPropertiesUnionAsApacheTomcatWorkloadInstanceModelCustomPropertiesResponse(
        item,
      ),
    IISWorkloadInstanceModelCustomPropertiesResponse item =>
      WorkloadInstanceModelPropertiesResponseCustomPropertiesUnionAsIISWorkloadInstanceModelCustomPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WorkloadInstanceModelPropertiesResponseCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WorkloadInstanceModelPropertiesResponseCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'ApacheTomcatWorkloadInstanceModelCustomProperties' =>
      WorkloadInstanceModelPropertiesResponseCustomPropertiesUnionAsApacheTomcatWorkloadInstanceModelCustomPropertiesResponse(
        ApacheTomcatWorkloadInstanceModelCustomPropertiesResponse.fromMap(map),
      ),
    'IISWorkloadInstanceModelCustomProperties' =>
      WorkloadInstanceModelPropertiesResponseCustomPropertiesUnionAsIISWorkloadInstanceModelCustomPropertiesResponse(
        IISWorkloadInstanceModelCustomPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WorkloadInstanceModelPropertiesResponseCustomPropertiesUnion discriminator',
    ),
  };
}

final class const WorkloadInstanceModelPropertiesResponseCustomPropertiesUnionAsApacheTomcatWorkloadInstanceModelCustomPropertiesResponse(
  final ApacheTomcatWorkloadInstanceModelCustomPropertiesResponse value,
) extends WorkloadInstanceModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'ApacheTomcatWorkloadInstanceModelCustomProperties',
    ...value.toMap(),
  };
}

final class const WorkloadInstanceModelPropertiesResponseCustomPropertiesUnionAsIISWorkloadInstanceModelCustomPropertiesResponse(
  final IISWorkloadInstanceModelCustomPropertiesResponse value,
) extends WorkloadInstanceModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'IISWorkloadInstanceModelCustomProperties',
    ...value.toMap(),
  };
}
