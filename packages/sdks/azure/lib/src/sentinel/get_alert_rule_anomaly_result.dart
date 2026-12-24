// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_alert_rule_anomaly_multi_select_observation.dart';
import 'get_alert_rule_anomaly_prioritized_exclude_observation.dart';
import 'get_alert_rule_anomaly_required_data_connector.dart';
import 'get_alert_rule_anomaly_single_select_observation.dart';
import 'get_alert_rule_anomaly_threshold_observation.dart';

/// Result data returned by getAlertRuleAnomaly.
class const GetAlertRuleAnomalyResult({
  /// The version of the Anomaly Security ML Analytics Settings.
  final int? anomalySettingsVersion,

  /// The anomaly version of the Anomaly Alert Rule.
  final String? anomalyVersion,

  /// The description of the threshold observation.
  final String? description,
  final String? displayName,

  /// Is the Anomaly Alert Rule enabled?
  final bool? enabled,

  /// The frequency the Anomaly Alert Rule will be run.
  final String? frequency,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? logAnalyticsWorkspaceId,
  final String? mode,

  /// A list of `multiSelectObservation` blocks as defined below.
  final List<GetAlertRuleAnomalyMultiSelectObservation>?
  multiSelectObservations,

  /// The name of the threshold observation.
  final String? name,

  /// A list of `prioritizedExcludeObservation` blocks as defined below.
  final List<GetAlertRuleAnomalyPrioritizedExcludeObservation>?
  prioritizedExcludeObservations,

  /// A `requiredDataConnector` block as defined below.
  final List<GetAlertRuleAnomalyRequiredDataConnector>? requiredDataConnectors,

  /// The ID of the anomaly settings definition Id.
  final String? settingsDefinitionId,

  /// A list of `singleSelectObservation` blocks as defined below.
  final List<GetAlertRuleAnomalySingleSelectObservation>?
  singleSelectObservations,

  /// A list of categories of attacks by which to classify the rule.
  final List<String>? tactics,

  /// A list of techniques of attacks by which to classify the rule.
  final List<String>? techniques,

  /// A list of `thresholdObservation` blocks as defined below.
  final List<GetAlertRuleAnomalyThresholdObservation>? thresholdObservations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anomalySettingsVersion': ?anomalySettingsVersion,
      'anomalyVersion': ?anomalyVersion,
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'frequency': ?frequency,
      'id': ?id,
      'logAnalyticsWorkspaceId': ?logAnalyticsWorkspaceId,
      'mode': ?mode,
      'multiSelectObservations': ?switch (multiSelectObservations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAlertRuleAnomalyMultiSelectObservation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'prioritizedExcludeObservations':
          ?switch (prioritizedExcludeObservations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetAlertRuleAnomalyPrioritizedExcludeObservation,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'requiredDataConnectors': ?switch (requiredDataConnectors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAlertRuleAnomalyRequiredDataConnector,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'settingsDefinitionId': ?settingsDefinitionId,
      'singleSelectObservations': ?switch (singleSelectObservations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAlertRuleAnomalySingleSelectObservation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tactics': ?tactics,
      'techniques': ?techniques,
      'thresholdObservations': ?switch (thresholdObservations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAlertRuleAnomalyThresholdObservation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anomalySettingsVersion: pulumi.decodeOptional(
        map['anomalySettingsVersion'],
        pulumi.decodeInt,
      ),
      anomalyVersion: pulumi.decodeOptional(
        map['anomalyVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      frequency: pulumi.decodeOptional(map['frequency'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logAnalyticsWorkspaceId: pulumi.decodeOptional(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      multiSelectObservations: pulumi.decodeOptional(
        map['multiSelectObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAlertRuleAnomalyMultiSelectObservation.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      prioritizedExcludeObservations: pulumi.decodeOptional(
        map['prioritizedExcludeObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAlertRuleAnomalyPrioritizedExcludeObservation.fromMap,
        ),
      ),
      requiredDataConnectors: pulumi.decodeOptional(
        map['requiredDataConnectors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAlertRuleAnomalyRequiredDataConnector.fromMap,
        ),
      ),
      settingsDefinitionId: pulumi.decodeOptional(
        map['settingsDefinitionId'],
        pulumi.decodeString,
      ),
      singleSelectObservations: pulumi.decodeOptional(
        map['singleSelectObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAlertRuleAnomalySingleSelectObservation.fromMap,
        ),
      ),
      tactics: pulumi.decodeOptional(
        map['tactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      techniques: pulumi.decodeOptional(
        map['techniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      thresholdObservations: pulumi.decodeOptional(
        map['thresholdObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAlertRuleAnomalyThresholdObservation.fromMap,
        ),
      ),
    );
  }
}
