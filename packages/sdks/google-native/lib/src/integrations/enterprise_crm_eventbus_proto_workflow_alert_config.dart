// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_base_alert_config_error_enum_list.dart';
import 'enterprise_crm_eventbus_proto_base_alert_config_threshold_value.dart';
import 'enterprise_crm_eventbus_proto_workflow_alert_config_metric_type.dart';
import 'enterprise_crm_eventbus_proto_workflow_alert_config_threshold_type.dart';

/// Message to be used to configure custom alerting in the {@code EventConfig} protos for an event.
class const EnterpriseCrmEventbusProtoWorkflowAlertConfig({
  /// For an EXPECTED_MIN threshold, this aggregation_period must be lesser than 24 hours.
  final pulumi.Input<String?>? aggregationPeriod,

  /// Set to false by default. When set to true, the metrics are not aggregated or pushed to Monarch for this workflow alert.
  final pulumi.Input<bool?>? alertDisabled,

  /// A name to identify this alert. This will be displayed in the alert subject. If set, this name should be unique within the scope of the workflow.
  final pulumi.Input<String?>? alertName,

  /// Client associated with this alert configuration.
  final pulumi.Input<String?>? clientId,

  /// Should be specified only for *AVERAGE_DURATION and *PERCENTILE_DURATION metrics. This member should be used to specify what duration value the metrics should exceed for the alert to trigger.
  final pulumi.Input<String?>? durationThresholdMs,
  final pulumi.Input<EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumList?>?
  errorEnumList,
  final pulumi.Input<EnterpriseCrmEventbusProtoWorkflowAlertConfigMetricType?>?
  metricType,

  /// For how many contiguous aggregation periods should the expected min or max be violated for the alert to be fired.
  final pulumi.Input<int?>? numAggregationPeriods,

  /// For either events or tasks, depending on the type of alert, count only final attempts, not retries.
  final pulumi.Input<bool?>? onlyFinalAttempt,

  /// Link to a playbook for resolving the issue that triggered this alert.
  final pulumi.Input<String?>? playbookUrl,

  /// The threshold type, whether lower(expected_min) or upper(expected_max), for which this alert is being configured. If value falls below expected_min or exceeds expected_max, an alert will be fired.
  final pulumi.Input<
    EnterpriseCrmEventbusProtoWorkflowAlertConfigThresholdType?
  >?
  thresholdType,

  /// The metric value, above or below which the alert should be triggered.
  final pulumi.Input<EnterpriseCrmEventbusProtoBaseAlertConfigThresholdValue?>?
  thresholdValue,
  final pulumi.Input<EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumList?>?
  warningEnumList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationPeriod': ?aggregationPeriod,
      'alertDisabled': ?alertDisabled,
      'alertName': ?alertName,
      'clientId': ?clientId,
      'durationThresholdMs': ?durationThresholdMs,
      'errorEnumList':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumList,
            Map<String, dynamic>
          >(errorEnumList, (value) => value.toMap()),
      'metricType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoWorkflowAlertConfigMetricType,
            String
          >(metricType, (value) => value.wireValue),
      'numAggregationPeriods': ?numAggregationPeriods,
      'onlyFinalAttempt': ?onlyFinalAttempt,
      'playbookUrl': ?playbookUrl,
      'thresholdType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoWorkflowAlertConfigThresholdType,
            String
          >(thresholdType, (value) => value.wireValue),
      'thresholdValue':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoBaseAlertConfigThresholdValue,
            Map<String, dynamic>
          >(thresholdValue, (value) => value.toMap()),
      'warningEnumList':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumList,
            Map<String, dynamic>
          >(warningEnumList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationPeriod: pulumi.decodeOptionalInput(
        map['aggregationPeriod'],
        pulumi.decodeString,
      ),
      alertDisabled: pulumi.decodeOptionalInput(
        map['alertDisabled'],
        pulumi.decodeBool,
      ),
      alertName: pulumi.decodeOptionalInput(
        map['alertName'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      durationThresholdMs: pulumi.decodeOptionalInput(
        map['durationThresholdMs'],
        pulumi.decodeString,
      ),
      errorEnumList: pulumi.decodeOptionalObjectInput(
        map['errorEnumList'],
        EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumList.fromMap,
      ),
      metricType: pulumi.decodeEnumOptionalInput(
        map['metricType'],
        EnterpriseCrmEventbusProtoWorkflowAlertConfigMetricType.fromValue,
      ),
      numAggregationPeriods: pulumi.decodeOptionalInput(
        map['numAggregationPeriods'],
        pulumi.decodeInt,
      ),
      onlyFinalAttempt: pulumi.decodeOptionalInput(
        map['onlyFinalAttempt'],
        pulumi.decodeBool,
      ),
      playbookUrl: pulumi.decodeOptionalInput(
        map['playbookUrl'],
        pulumi.decodeString,
      ),
      thresholdType: pulumi.decodeEnumOptionalInput(
        map['thresholdType'],
        EnterpriseCrmEventbusProtoWorkflowAlertConfigThresholdType.fromValue,
      ),
      thresholdValue: pulumi.decodeOptionalObjectInput(
        map['thresholdValue'],
        EnterpriseCrmEventbusProtoBaseAlertConfigThresholdValue.fromMap,
      ),
      warningEnumList: pulumi.decodeOptionalObjectInput(
        map['warningEnumList'],
        EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumList.fromMap,
      ),
    );
  }
}
