// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_anomaly_duplicate_multi_select_observation.dart';
import 'alert_rule_anomaly_duplicate_prioritized_exclude_observation.dart';
import 'alert_rule_anomaly_duplicate_required_data_connector.dart';
import 'alert_rule_anomaly_duplicate_single_select_observation.dart';
import 'alert_rule_anomaly_duplicate_threshold_observation.dart';

/// Input properties used for looking up and filtering AlertRuleAnomalyDuplicate resources.
class const AlertRuleAnomalyDuplicateState({
  /// The version of the Anomaly Security ML Analytics Settings.
  final pulumi.Input<int?>? anomalySettingsVersion,

  /// The anomaly version of the Anomaly Alert Rule.
  final pulumi.Input<String?>? anomalyVersion,

  /// The ID of the built-in Anomaly Alert Rule. Changing this forces a new Duplicated Anomaly Alert Rule to be created.
  final pulumi.Input<String?>? builtInRuleId,

  /// The description of the Anomaly Alert Rule.
  final pulumi.Input<String?>? description,

  /// The Display Name of the built-in Anomaly Alert Rule.
  final pulumi.Input<String?>? displayName,

  /// Should the Duplicated Anomaly Alert Rule be enabled?
  final pulumi.Input<bool?>? enabled,

  /// The frequency the Anomaly Alert Rule will be run, such as "P1D".
  final pulumi.Input<String?>? frequency,

  /// Whether the current settings of the Anomaly Alert Rule equals default settings.
  final pulumi.Input<bool?>? isDefaultSettings,

  /// The ID of the Log Analytics Workspace. Changing this forces a new Duplicated Anomaly Alert Rule to be created.
  final pulumi.Input<String?>? logAnalyticsWorkspaceId,

  /// mode of the Duplicated Anomaly Alert Rule. Possible Values are `Production` and `Flighting`.
  final pulumi.Input<String?>? mode,

  /// A list of `multiSelectObservation` blocks as defined below.
  final pulumi.Input<List<AlertRuleAnomalyDuplicateMultiSelectObservation>?>?
  multiSelectObservations,
  final pulumi.Input<String?>? name,

  /// A list of `prioritizedExcludeObservation` blocks as defined below.
  final pulumi.Input<
    List<AlertRuleAnomalyDuplicatePrioritizedExcludeObservation>?
  >?
  prioritizedExcludeObservations,

  /// A `requiredDataConnector` block as defined below.
  final pulumi.Input<List<AlertRuleAnomalyDuplicateRequiredDataConnector>?>?
  requiredDataConnectors,

  /// The ID of the anomaly settings definition Id.
  final pulumi.Input<String?>? settingsDefinitionId,

  /// A list of `singleSelectObservation` blocks as defined below.
  final pulumi.Input<List<AlertRuleAnomalyDuplicateSingleSelectObservation>?>?
  singleSelectObservations,

  /// A list of categories of attacks by which to classify the rule.
  final pulumi.Input<List<String>?>? tactics,

  /// A list of techniques of attacks by which to classify the rule.
  final pulumi.Input<List<String>?>? techniques,

  /// A list of `thresholdObservation` blocks as defined below.
  ///
  /// &gt; **Note:** un-specified `multiSelectObservation`, `singleSelectObservation`, `prioritizedExcludeObservation` and `thresholdObservation` will be inherited from the built-in Anomaly Alert Rule.
  final pulumi.Input<List<AlertRuleAnomalyDuplicateThresholdObservation>?>?
  thresholdObservations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anomalySettingsVersion': ?anomalySettingsVersion,
      'anomalyVersion': ?anomalyVersion,
      'builtInRuleId': ?builtInRuleId,
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'frequency': ?frequency,
      'isDefaultSettings': ?isDefaultSettings,
      'logAnalyticsWorkspaceId': ?logAnalyticsWorkspaceId,
      'mode': ?mode,
      'multiSelectObservations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleAnomalyDuplicateMultiSelectObservation>,
            List<Map<String, dynamic>>
          >(
            multiSelectObservations,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnomalyDuplicateMultiSelectObservation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'prioritizedExcludeObservations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleAnomalyDuplicatePrioritizedExcludeObservation>,
            List<Map<String, dynamic>>
          >(
            prioritizedExcludeObservations,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnomalyDuplicatePrioritizedExcludeObservation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requiredDataConnectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleAnomalyDuplicateRequiredDataConnector>,
            List<Map<String, dynamic>>
          >(
            requiredDataConnectors,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnomalyDuplicateRequiredDataConnector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'settingsDefinitionId': ?settingsDefinitionId,
      'singleSelectObservations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleAnomalyDuplicateSingleSelectObservation>,
            List<Map<String, dynamic>>
          >(
            singleSelectObservations,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnomalyDuplicateSingleSelectObservation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tactics': ?tactics,
      'techniques': ?techniques,
      'thresholdObservations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleAnomalyDuplicateThresholdObservation>,
            List<Map<String, dynamic>>
          >(
            thresholdObservations,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleAnomalyDuplicateThresholdObservation,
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
      builtInRuleId: pulumi.decodeOptionalInput(
        map['builtInRuleId'],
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
      isDefaultSettings: pulumi.decodeOptionalInput(
        map['isDefaultSettings'],
        pulumi.decodeBool,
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
          AlertRuleAnomalyDuplicateMultiSelectObservation.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prioritizedExcludeObservations: pulumi.decodeOptionalInput(
        map['prioritizedExcludeObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnomalyDuplicatePrioritizedExcludeObservation.fromMap,
        ),
      ),
      requiredDataConnectors: pulumi.decodeOptionalInput(
        map['requiredDataConnectors'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnomalyDuplicateRequiredDataConnector.fromMap,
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
          AlertRuleAnomalyDuplicateSingleSelectObservation.fromMap,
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
          AlertRuleAnomalyDuplicateThresholdObservation.fromMap,
        ),
      ),
    );
  }
}
