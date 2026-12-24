// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the provisioned Event Hub-compatible endpoint used by the IoT hub.
class const EventHubPropertiesResponse({
  /// The Event Hub-compatible endpoint.
  required final pulumi.Input<String> endpoint,

  /// The number of partitions for receiving device-to-cloud messages in the Event Hub-compatible endpoint. See: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-messaging#device-to-cloud-messages.
  final pulumi.Input<int?>? partitionCount,

  /// The partition ids in the Event Hub-compatible endpoint.
  required final pulumi.Input<List<String>> partitionIds,

  /// The Event Hub-compatible name.
  required final pulumi.Input<String> path,

  /// The retention time for device-to-cloud messages in days. See: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-messaging#device-to-cloud-messages
  final pulumi.Input<double?>? retentionTimeInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'partitionCount': ?partitionCount,
      'partitionIds': partitionIds,
      'path': path,
      'retentionTimeInDays': ?retentionTimeInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      partitionCount: pulumi.decodeOptionalInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      partitionIds: pulumi.decodeInput(
        map['partitionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      retentionTimeInDays: pulumi.decodeOptionalInput(
        map['retentionTimeInDays'],
        pulumi.decodeNumber,
      ),
    );
  }
}
