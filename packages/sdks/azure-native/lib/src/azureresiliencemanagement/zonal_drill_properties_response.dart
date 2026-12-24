// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_properties_of_drill_response.dart';
import 'attention_reason_response.dart';
import 'chaos_experiment_properties_of_drill_response.dart';
import 'chaos_resource_properties_of_drill_response.dart';
import 'error_detail_response.dart';
import 'health_model_properties_of_drill_response.dart';
import 'last_run_properties_response.dart';
import 'managed_on_behalf_of_configuration_response.dart';
import 'metrics_properties_of_drill_response.dart';
import 'monitoring_properties_of_drill_response.dart';
import 'recovery_plan_properties_of_drill_response.dart';
import 'system_metadata_response.dart';

/// Definition of Zonal Drill properties.
class const ZonalDrillPropertiesResponse({
  /// Attention reason if the ReadinessState is 'NeedsAttention'.
  required final pulumi.Input<AttentionReasonResponse> attentionReason,

  /// Chaos Experiment properties.
  final pulumi.Input<ChaosExperimentPropertiesOfDrillResponse?>?
  chaosExperimentProperties,

  /// Chaos Resource properties.
  final pulumi.Input<ChaosResourcePropertiesOfDrillResponse?>?
  chaosResourceProperties,

  /// Properties for internal resources that are created for the Drill.
  final pulumi.Input<AssetPropertiesOfDrillResponse?>? drillAssetProperties,

  /// Enum for Drill type object hierarchy.
  /// Expected value is 'Zonal'.
  final pulumi.Input<String?>? drillType,

  /// Error details associated with the resource.
  required final pulumi.Input<ErrorDetailResponse> errorDetails,

  /// Readiness state of the Drill.
  required final pulumi.Input<String> executionReadinessState,

  /// Execution state of the Drill. Whether it is currently running or not.
  required final pulumi.Input<String> executionState,

  /// HealthModel properties.
  final pulumi.Input<HealthModelPropertiesOfDrillResponse?>?
  healthModelProperties,

  /// Last resync and readiness check time.
  required final pulumi.Input<String> lastResyncReadinessCheckTime,

  /// Last run properties.
  required final pulumi.Input<LastRunPropertiesResponse> lastRunProperties,

  /// Last sync time.
  required final pulumi.Input<String> lastSyncTime,

  /// Managed RG v2 properties.
  required final pulumi.Input<ManagedOnBehalfOfConfigurationResponse>
  managedOnBehalfOfConfiguration,

  /// Metric properties.
  final pulumi.Input<MetricsPropertiesOfDrillResponse?>? metricsProperties,

  /// Monitoring properties of the Drill.
  final pulumi.Input<MonitoringPropertiesOfDrillResponse?>?
  monitoringProperties,

  /// Status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// RBAC setup mode.
  final pulumi.Input<String?>? rbacSetupMode,

  /// ROPlan properties.
  final pulumi.Input<RecoveryPlanPropertiesOfDrillResponse?>?
  recoveryPlanProperties,

  /// Parent SG resource.
  required final pulumi.Input<String> serviceGroupId,

  /// Internal System Metadata, to be used by internal components only.
  required final pulumi.Input<SystemMetadataResponse> systemMetadata,

  /// An indication whether a VM is included in this Zonal Drill. If not, RO is not needed.
  required final pulumi.Input<String> vmsPresent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attentionReason':
          pulumi.Input.mapInputValue<
            AttentionReasonResponse,
            Map<String, dynamic>
          >(attentionReason, (value) => value.toMap()),
      'chaosExperimentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ChaosExperimentPropertiesOfDrillResponse,
            Map<String, dynamic>
          >(chaosExperimentProperties, (value) => value.toMap()),
      'chaosResourceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ChaosResourcePropertiesOfDrillResponse,
            Map<String, dynamic>
          >(chaosResourceProperties, (value) => value.toMap()),
      'drillAssetProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AssetPropertiesOfDrillResponse,
            Map<String, dynamic>
          >(drillAssetProperties, (value) => value.toMap()),
      'drillType': ?drillType,
      'errorDetails':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            errorDetails,
            (value) => value.toMap(),
          ),
      'executionReadinessState': executionReadinessState,
      'executionState': executionState,
      'healthModelProperties':
          ?pulumi.Input.mapOptionalInputValue<
            HealthModelPropertiesOfDrillResponse,
            Map<String, dynamic>
          >(healthModelProperties, (value) => value.toMap()),
      'lastResyncReadinessCheckTime': lastResyncReadinessCheckTime,
      'lastRunProperties':
          pulumi.Input.mapInputValue<
            LastRunPropertiesResponse,
            Map<String, dynamic>
          >(lastRunProperties, (value) => value.toMap()),
      'lastSyncTime': lastSyncTime,
      'managedOnBehalfOfConfiguration':
          pulumi.Input.mapInputValue<
            ManagedOnBehalfOfConfigurationResponse,
            Map<String, dynamic>
          >(managedOnBehalfOfConfiguration, (value) => value.toMap()),
      'metricsProperties':
          ?pulumi.Input.mapOptionalInputValue<
            MetricsPropertiesOfDrillResponse,
            Map<String, dynamic>
          >(metricsProperties, (value) => value.toMap()),
      'monitoringProperties':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringPropertiesOfDrillResponse,
            Map<String, dynamic>
          >(monitoringProperties, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'rbacSetupMode': ?rbacSetupMode,
      'recoveryPlanProperties':
          ?pulumi.Input.mapOptionalInputValue<
            RecoveryPlanPropertiesOfDrillResponse,
            Map<String, dynamic>
          >(recoveryPlanProperties, (value) => value.toMap()),
      'serviceGroupId': serviceGroupId,
      'systemMetadata':
          pulumi.Input.mapInputValue<
            SystemMetadataResponse,
            Map<String, dynamic>
          >(systemMetadata, (value) => value.toMap()),
      'vmsPresent': vmsPresent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attentionReason: pulumi.decodeObjectInput(
        map['attentionReason'],
        AttentionReasonResponse.fromMap,
      ),
      chaosExperimentProperties: pulumi.decodeOptionalObjectInput(
        map['chaosExperimentProperties'],
        ChaosExperimentPropertiesOfDrillResponse.fromMap,
      ),
      chaosResourceProperties: pulumi.decodeOptionalObjectInput(
        map['chaosResourceProperties'],
        ChaosResourcePropertiesOfDrillResponse.fromMap,
      ),
      drillAssetProperties: pulumi.decodeOptionalObjectInput(
        map['drillAssetProperties'],
        AssetPropertiesOfDrillResponse.fromMap,
      ),
      drillType: pulumi.decodeOptionalInput(
        map['drillType'],
        pulumi.decodeString,
      ),
      errorDetails: pulumi.decodeObjectInput(
        map['errorDetails'],
        ErrorDetailResponse.fromMap,
      ),
      executionReadinessState: pulumi.decodeInput(
        map['executionReadinessState'],
        pulumi.decodeString,
      ),
      executionState: pulumi.decodeInput(
        map['executionState'],
        pulumi.decodeString,
      ),
      healthModelProperties: pulumi.decodeOptionalObjectInput(
        map['healthModelProperties'],
        HealthModelPropertiesOfDrillResponse.fromMap,
      ),
      lastResyncReadinessCheckTime: pulumi.decodeInput(
        map['lastResyncReadinessCheckTime'],
        pulumi.decodeString,
      ),
      lastRunProperties: pulumi.decodeObjectInput(
        map['lastRunProperties'],
        LastRunPropertiesResponse.fromMap,
      ),
      lastSyncTime: pulumi.decodeInput(
        map['lastSyncTime'],
        pulumi.decodeString,
      ),
      managedOnBehalfOfConfiguration: pulumi.decodeObjectInput(
        map['managedOnBehalfOfConfiguration'],
        ManagedOnBehalfOfConfigurationResponse.fromMap,
      ),
      metricsProperties: pulumi.decodeOptionalObjectInput(
        map['metricsProperties'],
        MetricsPropertiesOfDrillResponse.fromMap,
      ),
      monitoringProperties: pulumi.decodeOptionalObjectInput(
        map['monitoringProperties'],
        MonitoringPropertiesOfDrillResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rbacSetupMode: pulumi.decodeOptionalInput(
        map['rbacSetupMode'],
        pulumi.decodeString,
      ),
      recoveryPlanProperties: pulumi.decodeOptionalObjectInput(
        map['recoveryPlanProperties'],
        RecoveryPlanPropertiesOfDrillResponse.fromMap,
      ),
      serviceGroupId: pulumi.decodeInput(
        map['serviceGroupId'],
        pulumi.decodeString,
      ),
      systemMetadata: pulumi.decodeObjectInput(
        map['systemMetadata'],
        SystemMetadataResponse.fromMap,
      ),
      vmsPresent: pulumi.decodeInput(map['vmsPresent'], pulumi.decodeString),
    );
  }
}
