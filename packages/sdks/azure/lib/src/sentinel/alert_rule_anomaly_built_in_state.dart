// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_anomaly_built_in_multi_select_observation.dart';
import 'alert_rule_anomaly_built_in_prioritized_exclude_observation.dart';
import 'alert_rule_anomaly_built_in_required_data_connector.dart';
import 'alert_rule_anomaly_built_in_single_select_observation.dart';
import 'alert_rule_anomaly_built_in_threshold_observation.dart';

/// Input properties used for looking up and filtering AlertRuleAnomalyBuiltIn resources.
class const AlertRuleAnomalyBuiltInState({
  /// The version of the Anomaly Security ML Analytics Settings.
  final pulumi.Input<int?>? anomalySettingsVersion,

  /// The anomaly version of the Anomaly Alert Rule.
  final pulumi.Input<String?>? anomalyVersion,

  /// The description of the threshold observation.
  final pulumi.Input<String?>? description,

  /// The Display Name of the built-in Anomaly Alert Rule.
  ///
  /// &gt; **Note:** One of `name` or `displayName` block must be specified.
  final pulumi.Input<String?>? displayName,

  /// Should the Built-in Anomaly Alert Rule be enabled?
  final pulumi.Input<bool?>? enabled,

  /// The frequency the Anomaly Alert Rule will be run.
  final pulumi.Input<String?>? frequency,

  /// The ID of the Log Analytics Workspace. Changing this forces a new Built-in Anomaly Alert Rule to be created.
  final pulumi.Input<String?>? logAnalyticsWorkspaceId,

  /// mode of the Built-in Anomaly Alert Rule. Possible Values are `Production` and `Flighting`.
  final pulumi.Input<String?>? mode,

  /// A list of `multiSelectObservation` blocks as defined below.
  final pulumi.Input<List<AlertRuleAnomalyBuiltInMultiSelectObservation>?>?
  multiSelectObservations,

  /// The Name of the built-in Anomaly Alert Rule.
  final pulumi.Input<String?>? name,

  /// A list of `prioritizedExcludeObservation` blocks as defined below.
  final pulumi.Input<
    List<AlertRuleAnomalyBuiltInPrioritizedExcludeObservation>?
  >?
  prioritizedExcludeObservations,

  /// A `requiredDataConnector` block as defined below.
  final pulumi.Input<List<AlertRuleAnomalyBuiltInRequiredDataConnector>?>?
  requiredDataConnectors,

  /// The ID of the anomaly settings definition Id.
  final pulumi.Input<String?>? settingsDefinitionId,

  /// A list of `singleSelectObservation` blocks as defined below.
  final pulumi.Input<List<AlertRuleAnomalyBuiltInSingleSelectObservation>?>?
  singleSelectObservations,

  /// A list of categories of attacks by which to classify the rule.
  final pulumi.Input<List<String>?>? tactics,

  /// A list of techniques of attacks by which to classify the rule.
  final pulumi.Input<List<String>?>? techniques,

  /// A list of `thresholdObservation` blocks as defined below.
  final pulumi.Input<List<AlertRuleAnomalyBuiltInThresholdObservation>?>?
  thresholdObservations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anomalySettingsVersion': ?anomalySettingsVersion,
      'anomalyVersion': ?anomalyVersion,
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'frequency': ?frequency,
      'logAnalyticsWorkspaceId': ?logAnalyticsWorkspaceId,
      'mode': ?mode,
      'multiSelectObservations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleAnomalyBuiltInMultiSelectObservation>,
            List<Map<String, dynamic>>
          >(
            multiSelectObservations,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnomalyBuiltInMultiSelectObservation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'prioritizedExcludeObservations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleAnomalyBuiltInPrioritizedExcludeObservation>,
            List<Map<String, dynamic>>
          >(
            prioritizedExcludeObservations,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnomalyBuiltInPrioritizedExcludeObservation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requiredDataConnectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleAnomalyBuiltInRequiredDataConnector>,
            List<Map<String, dynamic>>
          >(
            requiredDataConnectors,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnomalyBuiltInRequiredDataConnector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'settingsDefinitionId': ?settingsDefinitionId,
      'singleSelectObservations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleAnomalyBuiltInSingleSelectObservation>,
            List<Map<String, dynamic>>
          >(
            singleSelectObservations,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnomalyBuiltInSingleSelectObservation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tactics': ?tactics,
      'techniques': ?techniques,
      'thresholdObservations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleAnomalyBuiltInThresholdObservation>,
            List<Map<String, dynamic>>
          >(
            thresholdObservations,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnomalyBuiltInThresholdObservation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anomalySettingsVersion: pulumi.decodeOptionalInput(
        map['anomalySettingsVersion'],
        pulumi.decodeInt,
      ),
      anomalyVersion: pulumi.decodeOptionalInput(
        map['anomalyVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeOptionalInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      multiSelectObservations: pulumi.decodeOptionalInput(
        map['multiSelectObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnomalyBuiltInMultiSelectObservation.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prioritizedExcludeObservations: pulumi.decodeOptionalInput(
        map['prioritizedExcludeObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnomalyBuiltInPrioritizedExcludeObservation.fromMap,
        ),
      ),
      requiredDataConnectors: pulumi.decodeOptionalInput(
        map['requiredDataConnectors'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnomalyBuiltInRequiredDataConnector.fromMap,
        ),
      ),
      settingsDefinitionId: pulumi.decodeOptionalInput(
        map['settingsDefinitionId'],
        pulumi.decodeString,
      ),
      singleSelectObservations: pulumi.decodeOptionalInput(
        map['singleSelectObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnomalyBuiltInSingleSelectObservation.fromMap,
        ),
      ),
      tactics: pulumi.decodeOptionalInput(
        map['tactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      techniques: pulumi.decodeOptionalInput(
        map['techniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      thresholdObservations: pulumi.decodeOptionalInput(
        map['thresholdObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnomalyBuiltInThresholdObservation.fromMap,
        ),
      ),
    );
  }
}
