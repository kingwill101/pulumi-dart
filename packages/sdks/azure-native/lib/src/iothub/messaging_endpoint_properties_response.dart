// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the messaging endpoints used by this IoT hub.
class const MessagingEndpointPropertiesResponse({
  /// The lock duration. See: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-file-upload.
  final pulumi.Input<String?>? lockDurationAsIso8601,

  /// The number of times the IoT hub attempts to deliver a message. See: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-file-upload.
  final pulumi.Input<int?>? maxDeliveryCount,

  /// The period of time for which a message is available to consume before it is expired by the IoT hub. See: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-file-upload.
  final pulumi.Input<String?>? ttlAsIso8601,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lockDurationAsIso8601': ?lockDurationAsIso8601,
      'maxDeliveryCount': ?maxDeliveryCount,
      'ttlAsIso8601': ?ttlAsIso8601,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lockDurationAsIso8601: pulumi.decodeOptionalInput(
        map['lockDurationAsIso8601'],
        pulumi.decodeString,
      ),
      maxDeliveryCount: pulumi.decodeOptionalInput(
        map['maxDeliveryCount'],
        pulumi.decodeInt,
      ),
      ttlAsIso8601: pulumi.decodeOptionalInput(
        map['ttlAsIso8601'],
        pulumi.decodeString,
      ),
    );
  }
}
