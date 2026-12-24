// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'io_thub_cloud_to_device_feedback.dart';

class const IoTHubCloudToDevice({
  /// The default time to live for cloud-to-device messages, specified as an [ISO 8601 timespan duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). This value must be between 1 minute and 48 hours. Defaults to `PT1H`.
  final pulumi.Input<String?>? defaultTtl,

  /// A `feedback` block as defined below.
  final pulumi.Input<List<IoTHubCloudToDeviceFeedback>?>? feedbacks,

  /// The maximum delivery count for cloud-to-device per-device queues. This value must be between `1` and `100`. Defaults to `10`.
  final pulumi.Input<int?>? maxDeliveryCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultTtl': ?defaultTtl,
      'feedbacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<IoTHubCloudToDeviceFeedback>,
            List<Map<String, dynamic>>
          >(
            feedbacks,
            (value) =>
                pulumi.Input.encodeList<
                  IoTHubCloudToDeviceFeedback,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxDeliveryCount': ?maxDeliveryCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultTtl: pulumi.decodeOptionalInput(
        map['defaultTtl'],
        pulumi.decodeString,
      ),
      feedbacks: pulumi.decodeOptionalInput(
        map['feedbacks'],
        (value) =>
            pulumi.decodeObjectList(value, IoTHubCloudToDeviceFeedback.fromMap),
      ),
      maxDeliveryCount: pulumi.decodeOptionalInput(
        map['maxDeliveryCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
