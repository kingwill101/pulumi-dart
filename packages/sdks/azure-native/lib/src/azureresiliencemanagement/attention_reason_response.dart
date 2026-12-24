// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_details_response.dart';

/// Reason why the Drill is in NeedsAttention state, and not ready to run.
class const AttentionReasonResponse({
  /// User MSI associated with chaos experiment object is deleted.
  final pulumi.Input<String?>? chaosExperimentUserMsi,

  /// Chaos resource for faulting exists or not.
  final pulumi.Input<String?>? chaosResource,

  /// Reason for Chaos Resource Creation failure
  final pulumi.Input<List<String>?>? chaosResourceCreationFailureReasons,

  /// User MSI associated with chaos resource object is deleted.
  final pulumi.Input<String?>? chaosResourceUserMsi,

  /// Errors related to Drill Monitoring resources.
  final pulumi.Input<List<ErrorDetailsResponse>?>? drillMonitoringErrors,

  /// Monitoring Resources created for Drill
  required final pulumi.Input<String> drillMonitoringResources,

  /// Drill object does not have the necessary RBAC to read the Azure Health Model.
  final pulumi.Input<String?>? drillRbacOnAzureHealthModel,

  /// Drill object does not have the necessary RBAC to read the Azure Monitoring Workspace account.
  final pulumi.Input<String?>? drillRbacOnAzureMonitoringWorkspace,

  /// Drill object does not have the necessary RBAC to run the chaos resource.
  final pulumi.Input<String?>? drillRbacOnChaosResource,

  /// Drill object does not have the necessary RBAC to run the chaos experiment.
  final pulumi.Input<String?>? drillRbacOnExperiment,

  /// Drill MSI does not have the necessary RBAC to read the Drill Monitoring resources.
  final pulumi.Input<String?>? drillRbacOnMonitoringResources,

  /// Drill object does not have the necessary RBAC to run the Recovery Plan.
  final pulumi.Input<String?>? drillRbacOnRecoveryPlan,

  /// Drill object does not have the necessary RBAC to read the SLO object.
  final pulumi.Input<String?>? drillRbacOnSlo,

  /// User MSI associated with Drill object is deleted.
  final pulumi.Input<String?>? drillUserMsi,

  /// RBAC required by Experiment MSI not setup on the target resources.
  final pulumi.Input<String?>? faultRbacOnTargets,

  /// Included resource in Drill.
  final pulumi.Input<String?>? includedResourceInDrill,

  /// List of required required Azure resource providers that are not registered in the subscription specified for chaos resource.
  final pulumi.Input<List<String>?>? missingRequiredResourceProviders,

  /// Monitoring RBAC required by Drill MSI not setup on the target resources.
  final pulumi.Input<String?>? monitoringRbacOnDrillResources,

  /// Permissions needed by the Drill MSI to read Azure Health Model.
  final pulumi.Input<List<String>?>? rbacNeededForDrillOnAzureHealthModel,

  /// Permissions needed by the Drill MSI to read Azure Monitoring Workspace account.
  final pulumi.Input<List<String>?>?
  rbacNeededForDrillOnAzureMonitoringWorkspace,

  /// Permissions needed by the Drill MSI to run the chaos resource.
  final pulumi.Input<List<String>?>? rbacNeededForDrillOnChaosResource,

  /// Permissions needed by the Drill MSI to Upload service group health data for monitoring.
  final pulumi.Input<List<String>?>?
  rbacNeededForDrillOnDrillMonitoringResources,

  /// Permissions needed by the Drill MSI to read health metrics data for resources in service group.
  final pulumi.Input<List<String>?>? rbacNeededForDrillOnDrillResources,

  /// Permissions needed by the Drill MSI to run the chaos experiment.
  final pulumi.Input<List<String>?>? rbacNeededForDrillOnExperiment,

  /// Permissions needed by the Drill MSI to run the Recovery Plan.
  final pulumi.Input<List<String>?>? rbacNeededForDrillOnRecoveryPlan,

  /// Permissions needed by the Drill MSI to read SLO object.
  final pulumi.Input<List<String>?>? rbacNeededForDrillOnSlo,

  /// RBAC required by Chaos Resource MSI not setup on the target resources.
  final pulumi.Input<String?>? rbacOnTargetResources,

  /// Resources associated in Recovery Plan and Drill are out of sync.
  final pulumi.Input<String?>? recoveryPlanAndDrillResourcesState,

  /// Associated RO ready or not.
  final pulumi.Input<String?>? roReadiness,

  /// RBAC required by AutomationAccount for runbook MSI not setup on the target resources.
  final pulumi.Input<String?>? runbookFaultRbacOnTargets,

  /// Resources in Service Group and Drill are out of sync.
  final pulumi.Input<String?>? serviceGroupAndDrillResourcesState,

  /// One or more Target or Capability object is deleted.
  final pulumi.Input<String?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chaosExperimentUserMsi': ?chaosExperimentUserMsi,
      'chaosResource': ?chaosResource,
      'chaosResourceCreationFailureReasons':
          ?chaosResourceCreationFailureReasons,
      'chaosResourceUserMsi': ?chaosResourceUserMsi,
      'drillMonitoringErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ErrorDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            drillMonitoringErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'drillMonitoringResources': drillMonitoringResources,
      'drillRbacOnAzureHealthModel': ?drillRbacOnAzureHealthModel,
      'drillRbacOnAzureMonitoringWorkspace':
          ?drillRbacOnAzureMonitoringWorkspace,
      'drillRbacOnChaosResource': ?drillRbacOnChaosResource,
      'drillRbacOnExperiment': ?drillRbacOnExperiment,
      'drillRbacOnMonitoringResources': ?drillRbacOnMonitoringResources,
      'drillRbacOnRecoveryPlan': ?drillRbacOnRecoveryPlan,
      'drillRbacOnSlo': ?drillRbacOnSlo,
      'drillUserMsi': ?drillUserMsi,
      'faultRbacOnTargets': ?faultRbacOnTargets,
      'includedResourceInDrill': ?includedResourceInDrill,
      'missingRequiredResourceProviders': ?missingRequiredResourceProviders,
      'monitoringRbacOnDrillResources': ?monitoringRbacOnDrillResources,
      'rbacNeededForDrillOnAzureHealthModel':
          ?rbacNeededForDrillOnAzureHealthModel,
      'rbacNeededForDrillOnAzureMonitoringWorkspace':
          ?rbacNeededForDrillOnAzureMonitoringWorkspace,
      'rbacNeededForDrillOnChaosResource': ?rbacNeededForDrillOnChaosResource,
      'rbacNeededForDrillOnDrillMonitoringResources':
          ?rbacNeededForDrillOnDrillMonitoringResources,
      'rbacNeededForDrillOnDrillResources': ?rbacNeededForDrillOnDrillResources,
      'rbacNeededForDrillOnExperiment': ?rbacNeededForDrillOnExperiment,
      'rbacNeededForDrillOnRecoveryPlan': ?rbacNeededForDrillOnRecoveryPlan,
      'rbacNeededForDrillOnSlo': ?rbacNeededForDrillOnSlo,
      'rbacOnTargetResources': ?rbacOnTargetResources,
      'recoveryPlanAndDrillResourcesState': ?recoveryPlanAndDrillResourcesState,
      'roReadiness': ?roReadiness,
      'runbookFaultRbacOnTargets': ?runbookFaultRbacOnTargets,
      'serviceGroupAndDrillResourcesState': ?serviceGroupAndDrillResourcesState,
      'targets': ?targets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chaosExperimentUserMsi: pulumi.decodeOptionalInput(
        map['chaosExperimentUserMsi'],
        pulumi.decodeString,
      ),
      chaosResource: pulumi.decodeOptionalInput(
        map['chaosResource'],
        pulumi.decodeString,
      ),
      chaosResourceCreationFailureReasons: pulumi.decodeOptionalInput(
        map['chaosResourceCreationFailureReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      chaosResourceUserMsi: pulumi.decodeOptionalInput(
        map['chaosResourceUserMsi'],
        pulumi.decodeString,
      ),
      drillMonitoringErrors: pulumi.decodeOptionalInput(
        map['drillMonitoringErrors'],
        (value) => pulumi.decodeObjectList(value, ErrorDetailsResponse.fromMap),
      ),
      drillMonitoringResources: pulumi.decodeInput(
        map['drillMonitoringResources'],
        pulumi.decodeString,
      ),
      drillRbacOnAzureHealthModel: pulumi.decodeOptionalInput(
        map['drillRbacOnAzureHealthModel'],
        pulumi.decodeString,
      ),
      drillRbacOnAzureMonitoringWorkspace: pulumi.decodeOptionalInput(
        map['drillRbacOnAzureMonitoringWorkspace'],
        pulumi.decodeString,
      ),
      drillRbacOnChaosResource: pulumi.decodeOptionalInput(
        map['drillRbacOnChaosResource'],
        pulumi.decodeString,
      ),
      drillRbacOnExperiment: pulumi.decodeOptionalInput(
        map['drillRbacOnExperiment'],
        pulumi.decodeString,
      ),
      drillRbacOnMonitoringResources: pulumi.decodeOptionalInput(
        map['drillRbacOnMonitoringResources'],
        pulumi.decodeString,
      ),
      drillRbacOnRecoveryPlan: pulumi.decodeOptionalInput(
        map['drillRbacOnRecoveryPlan'],
        pulumi.decodeString,
      ),
      drillRbacOnSlo: pulumi.decodeOptionalInput(
        map['drillRbacOnSlo'],
        pulumi.decodeString,
      ),
      drillUserMsi: pulumi.decodeOptionalInput(
        map['drillUserMsi'],
        pulumi.decodeString,
      ),
      faultRbacOnTargets: pulumi.decodeOptionalInput(
        map['faultRbacOnTargets'],
        pulumi.decodeString,
      ),
      includedResourceInDrill: pulumi.decodeOptionalInput(
        map['includedResourceInDrill'],
        pulumi.decodeString,
      ),
      missingRequiredResourceProviders: pulumi.decodeOptionalInput(
        map['missingRequiredResourceProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      monitoringRbacOnDrillResources: pulumi.decodeOptionalInput(
        map['monitoringRbacOnDrillResources'],
        pulumi.decodeString,
      ),
      rbacNeededForDrillOnAzureHealthModel: pulumi.decodeOptionalInput(
        map['rbacNeededForDrillOnAzureHealthModel'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rbacNeededForDrillOnAzureMonitoringWorkspace: pulumi.decodeOptionalInput(
        map['rbacNeededForDrillOnAzureMonitoringWorkspace'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rbacNeededForDrillOnChaosResource: pulumi.decodeOptionalInput(
        map['rbacNeededForDrillOnChaosResource'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rbacNeededForDrillOnDrillMonitoringResources: pulumi.decodeOptionalInput(
        map['rbacNeededForDrillOnDrillMonitoringResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rbacNeededForDrillOnDrillResources: pulumi.decodeOptionalInput(
        map['rbacNeededForDrillOnDrillResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rbacNeededForDrillOnExperiment: pulumi.decodeOptionalInput(
        map['rbacNeededForDrillOnExperiment'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rbacNeededForDrillOnRecoveryPlan: pulumi.decodeOptionalInput(
        map['rbacNeededForDrillOnRecoveryPlan'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rbacNeededForDrillOnSlo: pulumi.decodeOptionalInput(
        map['rbacNeededForDrillOnSlo'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rbacOnTargetResources: pulumi.decodeOptionalInput(
        map['rbacOnTargetResources'],
        pulumi.decodeString,
      ),
      recoveryPlanAndDrillResourcesState: pulumi.decodeOptionalInput(
        map['recoveryPlanAndDrillResourcesState'],
        pulumi.decodeString,
      ),
      roReadiness: pulumi.decodeOptionalInput(
        map['roReadiness'],
        pulumi.decodeString,
      ),
      runbookFaultRbacOnTargets: pulumi.decodeOptionalInput(
        map['runbookFaultRbacOnTargets'],
        pulumi.decodeString,
      ),
      serviceGroupAndDrillResourcesState: pulumi.decodeOptionalInput(
        map['serviceGroupAndDrillResourcesState'],
        pulumi.decodeString,
      ),
      targets: pulumi.decodeOptionalInput(map['targets'], pulumi.decodeString),
    );
  }
}
