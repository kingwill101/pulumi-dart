// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_model_monitoring_alert_config_email_alert_config_response.dart';

class const GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigResponse({
  /// Email alert config.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigEmailAlertConfigResponse
  >
  emailAlertConfig,

  /// Dump the anomalies to Cloud Logging. The anomalies will be put to json payload encoded from proto google.cloud.aiplatform.logging.ModelMonitoringAnomaliesLogEntry. This can be further sinked to Pub/Sub or any other services supported by Cloud Logging.
  required final pulumi.Input<bool> enableLogging,

  /// Resource names of the NotificationChannels to send alert. Must be of the format `projects//notificationChannels/`
  required final pulumi.Input<List<String>> notificationChannels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailAlertConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigEmailAlertConfigResponse,
            Map<String, dynamic>
          >(emailAlertConfig, (value) => value.toMap()),
      'enableLogging': enableLogging,
      'notificationChannels': notificationChannels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailAlertConfig: pulumi.decodeObjectInput(
        map['emailAlertConfig'],
        GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigEmailAlertConfigResponse
            .fromMap,
      ),
      enableLogging: pulumi.decodeInput(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
      notificationChannels: pulumi.decodeInput(
        map['notificationChannels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
