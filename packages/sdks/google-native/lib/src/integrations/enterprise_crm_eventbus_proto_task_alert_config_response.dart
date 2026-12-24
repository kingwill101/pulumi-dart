// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_base_alert_config_error_enum_list_response.dart';
import 'enterprise_crm_eventbus_proto_base_alert_config_threshold_value_response.dart';

/// Message to be used to configure alerting in the {@code TaskConfig} protos for tasks in an event.
class const EnterpriseCrmEventbusProtoTaskAlertConfigResponse({
  /// The period over which the metric value should be aggregated and evaluated. Format is , where integer should be a positive integer and unit should be one of (s,m,h,d,w) meaning (second, minute, hour, day, week).
  required final pulumi.Input<String> aggregationPeriod,

  /// Set to false by default. When set to true, the metrics are not aggregated or pushed to Monarch for this workflow alert.
  required final pulumi.Input<bool> alertDisabled,

  /// A name to identify this alert. This will be displayed in the alert subject. If set, this name should be unique in within the scope of the containing workflow.
  required final pulumi.Input<String> alertName,

  /// Client associated with this alert configuration. Must be a client enabled in one of the containing workflow's triggers.
  required final pulumi.Input<String> clientId,

  /// Should be specified only for TASK_AVERAGE_DURATION and TASK_PERCENTILE_DURATION metrics. This member should be used to specify what duration value the metrics should exceed for the alert to trigger.
  required final pulumi.Input<String> durationThresholdMs,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListResponse
  >
  errorEnumList,
  required final pulumi.Input<String> metricType,

  /// For how many contiguous aggregation periods should the expected min or max be violated for the alert to be fired.
  required final pulumi.Input<int> numAggregationPeriods,

  /// Only count final task attempts, not retries.
  required final pulumi.Input<bool> onlyFinalAttempt,

  /// Link to a playbook for resolving the issue that triggered this alert.
  required final pulumi.Input<String> playbookUrl,

  /// The threshold type for which this alert is being configured. If value falls below expected_min or exceeds expected_max, an alert will be fired.
  required final pulumi.Input<String> thresholdType,

  /// The metric value, above or below which the alert should be triggered.
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoBaseAlertConfigThresholdValueResponse
  >
  thresholdValue,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListResponse
  >
  warningEnumList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationPeriod': aggregationPeriod,
      'alertDisabled': alertDisabled,
      'alertName': alertName,
      'clientId': clientId,
      'durationThresholdMs': durationThresholdMs,
      'errorEnumList':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListResponse,
            Map<String, dynamic>
          >(errorEnumList, (value) => value.toMap()),
      'metricType': metricType,
      'numAggregationPeriods': numAggregationPeriods,
      'onlyFinalAttempt': onlyFinalAttempt,
      'playbookUrl': playbookUrl,
      'thresholdType': thresholdType,
      'thresholdValue':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoBaseAlertConfigThresholdValueResponse,
            Map<String, dynamic>
          >(thresholdValue, (value) => value.toMap()),
      'warningEnumList':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListResponse,
            Map<String, dynamic>
          >(warningEnumList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationPeriod: pulumi.decodeInput(
        map['aggregationPeriod'],
        pulumi.decodeString,
      ),
      alertDisabled: pulumi.decodeInput(
        map['alertDisabled'],
        pulumi.decodeBool,
      ),
      alertName: pulumi.decodeInput(map['alertName'], pulumi.decodeString),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      durationThresholdMs: pulumi.decodeInput(
        map['durationThresholdMs'],
        pulumi.decodeString,
      ),
      errorEnumList: pulumi.decodeObjectInput(
        map['errorEnumList'],
        EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListResponse.fromMap,
      ),
      metricType: pulumi.decodeInput(map['metricType'], pulumi.decodeString),
      numAggregationPeriods: pulumi.decodeInput(
        map['numAggregationPeriods'],
        pulumi.decodeInt,
      ),
      onlyFinalAttempt: pulumi.decodeInput(
        map['onlyFinalAttempt'],
        pulumi.decodeBool,
      ),
      playbookUrl: pulumi.decodeInput(map['playbookUrl'], pulumi.decodeString),
      thresholdType: pulumi.decodeInput(
        map['thresholdType'],
        pulumi.decodeString,
      ),
      thresholdValue: pulumi.decodeObjectInput(
        map['thresholdValue'],
        EnterpriseCrmEventbusProtoBaseAlertConfigThresholdValueResponse.fromMap,
      ),
      warningEnumList: pulumi.decodeObjectInput(
        map['warningEnumList'],
        EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListResponse.fromMap,
      ),
    );
  }
}
