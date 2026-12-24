import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_model_response.dart';
import 'hyper_vto_az_stack_hciprotected_item_model_custom_properties_response.dart';
import 'protected_item_model_properties_response_current_job.dart';
import 'protected_item_model_properties_response_last_failed_enable_protection_job.dart';
import 'protected_item_model_properties_response_last_failed_planned_failover_job.dart';
import 'protected_item_model_properties_response_last_test_failover_job.dart';
import 'vmware_to_az_stack_hciprotected_item_model_custom_properties_response.dart';

/// Protected item model properties.
class const ProtectedItemModelPropertiesResponse({
  /// Gets or sets the allowed scenarios on the protected item.
  required final pulumi.Input<List<String>> allowedJobs,

  /// Gets or sets the protected item correlation Id.
  required final pulumi.Input<String> correlationId,
  required final pulumi.Input<ProtectedItemModelPropertiesResponseCurrentJob>
  currentJob,

  /// Protected item model custom properties.
  required final pulumi.Input<dynamic> customProperties,

  /// Gets or sets the DRA Id.
  required final pulumi.Input<String> draId,

  /// Gets or sets the fabric Id.
  required final pulumi.Input<String> fabricId,

  /// Gets or sets the fabric object Id.
  required final pulumi.Input<String> fabricObjectId,

  /// Gets or sets the fabric object name.
  required final pulumi.Input<String> fabricObjectName,

  /// Gets or sets the list of health errors.
  required final pulumi.Input<List<HealthErrorModelResponse>> healthErrors,
  required final pulumi.Input<
    ProtectedItemModelPropertiesResponseLastFailedEnableProtectionJob
  >
  lastFailedEnableProtectionJob,
  required final pulumi.Input<
    ProtectedItemModelPropertiesResponseLastFailedPlannedFailoverJob
  >
  lastFailedPlannedFailoverJob,

  /// Gets or sets the Last successful planned failover time.
  required final pulumi.Input<String> lastSuccessfulPlannedFailoverTime,

  /// Gets or sets the Last successful test failover time.
  required final pulumi.Input<String> lastSuccessfulTestFailoverTime,

  /// Gets or sets the Last successful unplanned failover time.
  required final pulumi.Input<String> lastSuccessfulUnplannedFailoverTime,
  required final pulumi.Input<
    ProtectedItemModelPropertiesResponseLastTestFailoverJob
  >
  lastTestFailoverJob,

  /// Gets or sets the policy name.
  required final pulumi.Input<String> policyName,

  /// Gets or sets the protection state.
  required final pulumi.Input<String> protectionState,

  /// Gets or sets the protection state description.
  required final pulumi.Input<String> protectionStateDescription,

  /// Gets or sets the provisioning state of the Dra.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the replication extension name.
  required final pulumi.Input<String> replicationExtensionName,

  /// Gets or sets protected item replication health.
  required final pulumi.Input<String> replicationHealth,

  /// Gets or sets a value indicating whether resynchronization is required or not.
  required final pulumi.Input<bool> resyncRequired,

  /// Gets or sets the resynchronization state.
  required final pulumi.Input<String> resynchronizationState,

  /// Gets or sets the source fabric provider Id.
  required final pulumi.Input<String> sourceFabricProviderId,

  /// Gets or sets the target DRA Id.
  required final pulumi.Input<String> targetDraId,

  /// Gets or sets the target fabric Id.
  required final pulumi.Input<String> targetFabricId,

  /// Gets or sets the target fabric provider Id.
  required final pulumi.Input<String> targetFabricProviderId,

  /// Gets or sets the test failover state.
  required final pulumi.Input<String> testFailoverState,

  /// Gets or sets the Test failover state description.
  required final pulumi.Input<String> testFailoverStateDescription,
}) {
  /// Typed view of [customProperties].
  pulumi.Output<ProtectedItemModelPropertiesResponseCustomPropertiesUnion>
  get customPropertiesValue =>
      pulumi.decodeUnionInput<
        ProtectedItemModelPropertiesResponseCustomPropertiesUnion
      >(
        customProperties,
        ProtectedItemModelPropertiesResponseCustomPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedJobs': allowedJobs,
      'correlationId': correlationId,
      'currentJob':
          pulumi.Input.mapInputValue<
            ProtectedItemModelPropertiesResponseCurrentJob,
            Map<String, dynamic>
          >(currentJob, (value) => value.toMap()),
      'customProperties': customProperties,
      'draId': draId,
      'fabricId': fabricId,
      'fabricObjectId': fabricObjectId,
      'fabricObjectName': fabricObjectName,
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
      'lastFailedEnableProtectionJob':
          pulumi.Input.mapInputValue<
            ProtectedItemModelPropertiesResponseLastFailedEnableProtectionJob,
            Map<String, dynamic>
          >(lastFailedEnableProtectionJob, (value) => value.toMap()),
      'lastFailedPlannedFailoverJob':
          pulumi.Input.mapInputValue<
            ProtectedItemModelPropertiesResponseLastFailedPlannedFailoverJob,
            Map<String, dynamic>
          >(lastFailedPlannedFailoverJob, (value) => value.toMap()),
      'lastSuccessfulPlannedFailoverTime': lastSuccessfulPlannedFailoverTime,
      'lastSuccessfulTestFailoverTime': lastSuccessfulTestFailoverTime,
      'lastSuccessfulUnplannedFailoverTime':
          lastSuccessfulUnplannedFailoverTime,
      'lastTestFailoverJob':
          pulumi.Input.mapInputValue<
            ProtectedItemModelPropertiesResponseLastTestFailoverJob,
            Map<String, dynamic>
          >(lastTestFailoverJob, (value) => value.toMap()),
      'policyName': policyName,
      'protectionState': protectionState,
      'protectionStateDescription': protectionStateDescription,
      'provisioningState': provisioningState,
      'replicationExtensionName': replicationExtensionName,
      'replicationHealth': replicationHealth,
      'resyncRequired': resyncRequired,
      'resynchronizationState': resynchronizationState,
      'sourceFabricProviderId': sourceFabricProviderId,
      'targetDraId': targetDraId,
      'targetFabricId': targetFabricId,
      'targetFabricProviderId': targetFabricProviderId,
      'testFailoverState': testFailoverState,
      'testFailoverStateDescription': testFailoverStateDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedJobs: pulumi.decodeInput(
        map['allowedJobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      currentJob: pulumi.decodeObjectInput(
        map['currentJob'],
        ProtectedItemModelPropertiesResponseCurrentJob.fromMap,
      ),
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => value,
      ),
      draId: pulumi.decodeInput(map['draId'], pulumi.decodeString),
      fabricId: pulumi.decodeInput(map['fabricId'], pulumi.decodeString),
      fabricObjectId: pulumi.decodeInput(
        map['fabricObjectId'],
        pulumi.decodeString,
      ),
      fabricObjectName: pulumi.decodeInput(
        map['fabricObjectName'],
        pulumi.decodeString,
      ),
      healthErrors: pulumi.decodeInput(
        map['healthErrors'],
        (value) =>
            pulumi.decodeObjectList(value, HealthErrorModelResponse.fromMap),
      ),
      lastFailedEnableProtectionJob: pulumi.decodeObjectInput(
        map['lastFailedEnableProtectionJob'],
        ProtectedItemModelPropertiesResponseLastFailedEnableProtectionJob
            .fromMap,
      ),
      lastFailedPlannedFailoverJob: pulumi.decodeObjectInput(
        map['lastFailedPlannedFailoverJob'],
        ProtectedItemModelPropertiesResponseLastFailedPlannedFailoverJob
            .fromMap,
      ),
      lastSuccessfulPlannedFailoverTime: pulumi.decodeInput(
        map['lastSuccessfulPlannedFailoverTime'],
        pulumi.decodeString,
      ),
      lastSuccessfulTestFailoverTime: pulumi.decodeInput(
        map['lastSuccessfulTestFailoverTime'],
        pulumi.decodeString,
      ),
      lastSuccessfulUnplannedFailoverTime: pulumi.decodeInput(
        map['lastSuccessfulUnplannedFailoverTime'],
        pulumi.decodeString,
      ),
      lastTestFailoverJob: pulumi.decodeObjectInput(
        map['lastTestFailoverJob'],
        ProtectedItemModelPropertiesResponseLastTestFailoverJob.fromMap,
      ),
      policyName: pulumi.decodeInput(map['policyName'], pulumi.decodeString),
      protectionState: pulumi.decodeInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      protectionStateDescription: pulumi.decodeInput(
        map['protectionStateDescription'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      replicationExtensionName: pulumi.decodeInput(
        map['replicationExtensionName'],
        pulumi.decodeString,
      ),
      replicationHealth: pulumi.decodeInput(
        map['replicationHealth'],
        pulumi.decodeString,
      ),
      resyncRequired: pulumi.decodeInput(
        map['resyncRequired'],
        pulumi.decodeBool,
      ),
      resynchronizationState: pulumi.decodeInput(
        map['resynchronizationState'],
        pulumi.decodeString,
      ),
      sourceFabricProviderId: pulumi.decodeInput(
        map['sourceFabricProviderId'],
        pulumi.decodeString,
      ),
      targetDraId: pulumi.decodeInput(map['targetDraId'], pulumi.decodeString),
      targetFabricId: pulumi.decodeInput(
        map['targetFabricId'],
        pulumi.decodeString,
      ),
      targetFabricProviderId: pulumi.decodeInput(
        map['targetFabricProviderId'],
        pulumi.decodeString,
      ),
      testFailoverState: pulumi.decodeInput(
        map['testFailoverState'],
        pulumi.decodeString,
      ),
      testFailoverStateDescription: pulumi.decodeInput(
        map['testFailoverStateDescription'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class ProtectedItemModelPropertiesResponseCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProtectedItemModelPropertiesResponseCustomPropertiesUnion item => item,
    HyperVToAzStackHCIProtectedItemModelCustomPropertiesResponse item =>
      ProtectedItemModelPropertiesResponseCustomPropertiesUnionAsHyperVToAzStackHCIProtectedItemModelCustomPropertiesResponse(
        item,
      ),
    VMwareToAzStackHCIProtectedItemModelCustomPropertiesResponse item =>
      ProtectedItemModelPropertiesResponseCustomPropertiesUnionAsVMwareToAzStackHCIProtectedItemModelCustomPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ProtectedItemModelPropertiesResponseCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ProtectedItemModelPropertiesResponseCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'HyperVToAzStackHCI' =>
      ProtectedItemModelPropertiesResponseCustomPropertiesUnionAsHyperVToAzStackHCIProtectedItemModelCustomPropertiesResponse(
        HyperVToAzStackHCIProtectedItemModelCustomPropertiesResponse.fromMap(
          map,
        ),
      ),
    'VMwareToAzStackHCI' =>
      ProtectedItemModelPropertiesResponseCustomPropertiesUnionAsVMwareToAzStackHCIProtectedItemModelCustomPropertiesResponse(
        VMwareToAzStackHCIProtectedItemModelCustomPropertiesResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown ProtectedItemModelPropertiesResponseCustomPropertiesUnion discriminator',
    ),
  };
}

final class const ProtectedItemModelPropertiesResponseCustomPropertiesUnionAsHyperVToAzStackHCIProtectedItemModelCustomPropertiesResponse(
  final HyperVToAzStackHCIProtectedItemModelCustomPropertiesResponse value,
) extends ProtectedItemModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVToAzStackHCI',
    ...value.toMap(),
  };
}

final class const ProtectedItemModelPropertiesResponseCustomPropertiesUnionAsVMwareToAzStackHCIProtectedItemModelCustomPropertiesResponse(
  final VMwareToAzStackHCIProtectedItemModelCustomPropertiesResponse value,
) extends ProtectedItemModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareToAzStackHCI',
    ...value.toMap(),
  };
}
