// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ConsumerGroup resources.
class const ConsumerGroupState({
  /// The name of the Event Hub-compatible endpoint in the IoT hub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? eventhubEndpointName,

  /// The name of the IoT Hub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? iothubName,

  /// The name of this Consumer Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group that contains the IoT hub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventhubEndpointName': ?eventhubEndpointName,
      'iothubName': ?iothubName,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventhubEndpointName: pulumi.decodeOptionalInput(
        map['eventhubEndpointName'],
        pulumi.decodeString,
      ),
      iothubName: pulumi.decodeOptionalInput(
        map['iothubName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
