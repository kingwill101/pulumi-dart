// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_properties_of_drill.dart';
import 'chaos_experiment_properties_of_drill.dart';
import 'chaos_resource_properties_of_drill.dart';
import 'health_model_properties_of_drill.dart';
import 'metrics_properties_of_drill.dart';
import 'monitoring_properties_of_drill.dart';
import 'recovery_plan_properties_of_drill.dart';

/// Definition of Regional Drill properties.
class const RegionalDrillProperties({
  /// Chaos Experiment properties.
  final pulumi.Input<ChaosExperimentPropertiesOfDrill?>?
  chaosExperimentProperties,

  /// Chaos Resource properties.
  final pulumi.Input<ChaosResourcePropertiesOfDrill?>? chaosResourceProperties,

  /// Properties for internal resources that are created for the Drill.
  final pulumi.Input<AssetPropertiesOfDrill?>? drillAssetProperties,

  /// Enum for Drill type object hierarchy.
  /// Expected value is 'Regional'.
  required final pulumi.Input<String> drillType,

  /// HealthModel properties.
  final pulumi.Input<HealthModelPropertiesOfDrill?>? healthModelProperties,

  /// Metric properties.
  final pulumi.Input<MetricsPropertiesOfDrill?>? metricsProperties,

  /// Monitoring properties of the Drill.
  final pulumi.Input<MonitoringPropertiesOfDrill?>? monitoringProperties,

  /// RBAC setup mode.
  final pulumi.Input<dynamic>? rbacSetupMode,

  /// ROPlan properties.
  final pulumi.Input<RecoveryPlanPropertiesOfDrill?>? recoveryPlanProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chaosExperimentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ChaosExperimentPropertiesOfDrill,
            Map<String, dynamic>
          >(chaosExperimentProperties, (value) => value.toMap()),
      'chaosResourceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ChaosResourcePropertiesOfDrill,
            Map<String, dynamic>
          >(chaosResourceProperties, (value) => value.toMap()),
      'drillAssetProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AssetPropertiesOfDrill,
            Map<String, dynamic>
          >(drillAssetProperties, (value) => value.toMap()),
      'drillType': drillType,
      'healthModelProperties':
          ?pulumi.Input.mapOptionalInputValue<
            HealthModelPropertiesOfDrill,
            Map<String, dynamic>
          >(healthModelProperties, (value) => value.toMap()),
      'metricsProperties':
          ?pulumi.Input.mapOptionalInputValue<
            MetricsPropertiesOfDrill,
            Map<String, dynamic>
          >(metricsProperties, (value) => value.toMap()),
      'monitoringProperties':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringPropertiesOfDrill,
            Map<String, dynamic>
          >(monitoringProperties, (value) => value.toMap()),
      'rbacSetupMode': ?rbacSetupMode,
      'recoveryPlanProperties':
          ?pulumi.Input.mapOptionalInputValue<
            RecoveryPlanPropertiesOfDrill,
            Map<String, dynamic>
          >(recoveryPlanProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chaosExperimentProperties: pulumi.decodeOptionalObjectInput(
        map['chaosExperimentProperties'],
        ChaosExperimentPropertiesOfDrill.fromMap,
      ),
      chaosResourceProperties: pulumi.decodeOptionalObjectInput(
        map['chaosResourceProperties'],
        ChaosResourcePropertiesOfDrill.fromMap,
      ),
      drillAssetProperties: pulumi.decodeOptionalObjectInput(
        map['drillAssetProperties'],
        AssetPropertiesOfDrill.fromMap,
      ),
      drillType: pulumi.decodeInput(map['drillType'], pulumi.decodeString),
      healthModelProperties: pulumi.decodeOptionalObjectInput(
        map['healthModelProperties'],
        HealthModelPropertiesOfDrill.fromMap,
      ),
      metricsProperties: pulumi.decodeOptionalObjectInput(
        map['metricsProperties'],
        MetricsPropertiesOfDrill.fromMap,
      ),
      monitoringProperties: pulumi.decodeOptionalObjectInput(
        map['monitoringProperties'],
        MonitoringPropertiesOfDrill.fromMap,
      ),
      rbacSetupMode: pulumi.decodeOptionalInput(
        map['rbacSetupMode'],
        (value) => value,
      ),
      recoveryPlanProperties: pulumi.decodeOptionalObjectInput(
        map['recoveryPlanProperties'],
        RecoveryPlanPropertiesOfDrill.fromMap,
      ),
    );
  }
}
