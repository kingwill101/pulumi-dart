// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the provisioned Event Hub-compatible endpoint used by the IoT hub.
class const EventHubProperties({
  /// The number of partitions for receiving device-to-cloud messages in the Event Hub-compatible endpoint. See: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-messaging#device-to-cloud-messages.
  final pulumi.Input<int?>? partitionCount,

  /// The retention time for device-to-cloud messages in days. See: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-messaging#device-to-cloud-messages
  final pulumi.Input<double?>? retentionTimeInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partitionCount': ?partitionCount,
      'retentionTimeInDays': ?retentionTimeInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionCount: pulumi.decodeOptionalInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      retentionTimeInDays: pulumi.decodeOptionalInput(
        map['retentionTimeInDays'],
        pulumi.decodeNumber,
      ),
    );
  }
}
