// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_integration_alert_config_threshold_value_response.dart';

/// Message to be used to configure custom alerting in the {@code EventConfig} protos for an event.
class const GoogleCloudIntegrationsV1alphaIntegrationAlertConfigResponse({
  /// The period over which the metric value should be aggregated and evaluated. Format is , where integer should be a positive integer and unit should be one of (s,m,h,d,w) meaning (second, minute, hour, day, week). For an EXPECTED_MIN threshold, this aggregation_period must be lesser than 24 hours.
  required final pulumi.Input<String> aggregationPeriod,

  /// For how many contiguous aggregation periods should the expected min or max be violated for the alert to be fired.
  required final pulumi.Input<int> alertThreshold,

  /// Set to false by default. When set to true, the metrics are not aggregated or pushed to Monarch for this integration alert.
  required final pulumi.Input<bool> disableAlert,

  /// Name of the alert. This will be displayed in the alert subject. If set, this name should be unique within the scope of the integration.
  required final pulumi.Input<String> displayName,

  /// Should be specified only for *AVERAGE_DURATION and *PERCENTILE_DURATION metrics. This member should be used to specify what duration value the metrics should exceed for the alert to trigger.
  required final pulumi.Input<String> durationThreshold,

  /// The type of metric.
  required final pulumi.Input<String> metricType,

  /// For either events or tasks, depending on the type of alert, count only final attempts, not retries.
  required final pulumi.Input<bool> onlyFinalAttempt,

  /// The threshold type, whether lower(expected_min) or upper(expected_max), for which this alert is being configured. If value falls below expected_min or exceeds expected_max, an alert will be fired.
  required final pulumi.Input<String> thresholdType,

  /// The metric value, above or below which the alert should be triggered.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaIntegrationAlertConfigThresholdValueResponse
  >
  thresholdValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationPeriod': aggregationPeriod,
      'alertThreshold': alertThreshold,
      'disableAlert': disableAlert,
      'displayName': displayName,
      'durationThreshold': durationThreshold,
      'metricType': metricType,
      'onlyFinalAttempt': onlyFinalAttempt,
      'thresholdType': thresholdType,
      'thresholdValue':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaIntegrationAlertConfigThresholdValueResponse,
            Map<String, dynamic>
          >(thresholdValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationPeriod: pulumi.decodeInput(
        map['aggregationPeriod'],
        pulumi.decodeString,
      ),
      alertThreshold: pulumi.decodeInput(
        map['alertThreshold'],
        pulumi.decodeInt,
      ),
      disableAlert: pulumi.decodeInput(map['disableAlert'], pulumi.decodeBool),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      durationThreshold: pulumi.decodeInput(
        map['durationThreshold'],
        pulumi.decodeString,
      ),
      metricType: pulumi.decodeInput(map['metricType'], pulumi.decodeString),
      onlyFinalAttempt: pulumi.decodeInput(
        map['onlyFinalAttempt'],
        pulumi.decodeBool,
      ),
      thresholdType: pulumi.decodeInput(
        map['thresholdType'],
        pulumi.decodeString,
      ),
      thresholdValue: pulumi.decodeObjectInput(
        map['thresholdValue'],
        GoogleCloudIntegrationsV1alphaIntegrationAlertConfigThresholdValueResponse
            .fromMap,
      ),
    );
  }
}
