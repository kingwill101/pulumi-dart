// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feedback_properties_response.dart';

/// The IoT hub cloud-to-device messaging properties.
class const CloudToDevicePropertiesResponse({
  /// The default time to live for cloud-to-device messages in the device queue. See: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-messaging#cloud-to-device-messages.
  final pulumi.Input<String?>? defaultTtlAsIso8601,

  /// The properties of the feedback queue for cloud-to-device messages.
  final pulumi.Input<FeedbackPropertiesResponse?>? feedback,

  /// The max delivery count for cloud-to-device messages in the device queue. See: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-messaging#cloud-to-device-messages.
  final pulumi.Input<int?>? maxDeliveryCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultTtlAsIso8601': ?defaultTtlAsIso8601,
      'feedback':
          ?pulumi.Input.mapOptionalInputValue<
            FeedbackPropertiesResponse,
            Map<String, dynamic>
          >(feedback, (value) => value.toMap()),
      'maxDeliveryCount': ?maxDeliveryCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultTtlAsIso8601: pulumi.decodeOptionalInput(
        map['defaultTtlAsIso8601'],
        pulumi.decodeString,
      ),
      feedback: pulumi.decodeOptionalObjectInput(
        map['feedback'],
        FeedbackPropertiesResponse.fromMap,
      ),
      maxDeliveryCount: pulumi.decodeOptionalInput(
        map['maxDeliveryCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
