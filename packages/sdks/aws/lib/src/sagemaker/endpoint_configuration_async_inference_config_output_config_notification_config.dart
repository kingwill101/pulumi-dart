// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointConfigurationAsyncInferenceConfigOutputConfigNotificationConfig({
  /// SNS topic to post a notification to when inference fails. If no topic is provided, no notification is sent on failure.
  final pulumi.Input<String?>? errorTopic,

  /// SNS topics where you want the inference response to be included. Valid values are `SUCCESS_NOTIFICATION_TOPIC` and `ERROR_NOTIFICATION_TOPIC`.
  final pulumi.Input<List<String>?>? includeInferenceResponseIns,

  /// SNS topic to post a notification to when inference completes successfully. If no topic is provided, no notification is sent on success.
  final pulumi.Input<String?>? successTopic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorTopic': ?errorTopic,
      'includeInferenceResponseIns': ?includeInferenceResponseIns,
      'successTopic': ?successTopic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorTopic: pulumi.decodeOptionalInput(
        map['errorTopic'],
        pulumi.decodeString,
      ),
      includeInferenceResponseIns: pulumi.decodeOptionalInput(
        map['includeInferenceResponseIns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      successTopic: pulumi.decodeOptionalInput(
        map['successTopic'],
        pulumi.decodeString,
      ),
    );
  }
}
