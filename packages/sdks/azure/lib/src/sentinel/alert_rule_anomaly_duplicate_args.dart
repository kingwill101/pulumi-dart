// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_anomaly_duplicate_multi_select_observation.dart';
import 'alert_rule_anomaly_duplicate_prioritized_exclude_observation.dart';
import 'alert_rule_anomaly_duplicate_single_select_observation.dart';
import 'alert_rule_anomaly_duplicate_threshold_observation.dart';

/// {@template pulumi_sentinel_alert_rule_anomaly_duplicate_alert_rule_anomaly_duplicate_args_doc}
/// The set of arguments for AlertRuleAnomalyDuplicate.
/// {@endtemplate}
/// {@macro pulumi_sentinel_alert_rule_anomaly_duplicate_alert_rule_anomaly_duplicate_args_doc}
class const AlertRuleAnomalyDuplicateArgs({
  /// The ID of the built-in Anomaly Alert Rule. Changing this forces a new Duplicated Anomaly Alert Rule to be created.
  required final pulumi.Input<String> builtInRuleId,

  /// The Display Name of the built-in Anomaly Alert Rule.
  required final pulumi.Input<String> displayName,

  /// Should the Duplicated Anomaly Alert Rule be enabled?
  required final pulumi.Input<bool> enabled,

  /// The ID of the Log Analytics Workspace. Changing this forces a new Duplicated Anomaly Alert Rule to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// mode of the Duplicated Anomaly Alert Rule. Possible Values are `Production` and `Flighting`.
  required final pulumi.Input<String> mode,

  /// A list of `multiSelectObservation` blocks as defined below.
  final pulumi.Input<List<AlertRuleAnomalyDuplicateMultiSelectObservation>?>?
  multiSelectObservations,

  /// A list of `prioritizedExcludeObservation` blocks as defined below.
  final pulumi.Input<
    List<AlertRuleAnomalyDuplicatePrioritizedExcludeObservation>?
  >?
  prioritizedExcludeObservations,

  /// A list of `singleSelectObservation` blocks as defined below.
  final pulumi.Input<List<AlertRuleAnomalyDuplicateSingleSelectObservation>?>?
  singleSelectObservations,

  /// A list of `thresholdObservation` blocks as defined below.
  ///
  /// &gt; **Note:** un-specified `multiSelectObservation`, `singleSelectObservation`, `prioritizedExcludeObservation` and `thresholdObservation` will be inherited from the built-in Anomaly Alert Rule.
  final pulumi.Input<List<AlertRuleAnomalyDuplicateThresholdObservation>?>?
  thresholdObservations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtInRuleId': builtInRuleId,
      'displayName': displayName,
      'enabled': enabled,
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'mode': mode,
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
      builtInRuleId: pulumi.decodeInput(
        map['builtInRuleId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      multiSelectObservations: pulumi.decodeOptionalInput(
        map['multiSelectObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnomalyDuplicateMultiSelectObservation.fromMap,
        ),
      ),
      prioritizedExcludeObservations: pulumi.decodeOptionalInput(
        map['prioritizedExcludeObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnomalyDuplicatePrioritizedExcludeObservation.fromMap,
        ),
      ),
      singleSelectObservations: pulumi.decodeOptionalInput(
        map['singleSelectObservations'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleAnomalyDuplicateSingleSelectObservation.fromMap,
        ),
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
