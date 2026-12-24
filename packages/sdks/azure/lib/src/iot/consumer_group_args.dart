// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_consumer_group_consumer_group_args_doc}
/// The set of arguments for ConsumerGroup.
/// {@endtemplate}
/// {@macro pulumi_iot_consumer_group_consumer_group_args_doc}
class const ConsumerGroupArgs({
  /// The name of the Event Hub-compatible endpoint in the IoT hub. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eventhubEndpointName,

  /// The name of the IoT Hub. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iothubName,

  /// The name of this Consumer Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group that contains the IoT hub. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventhubEndpointName': eventhubEndpointName,
      'iothubName': iothubName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventhubEndpointName: pulumi.decodeInput(
        map['eventhubEndpointName'],
        pulumi.decodeString,
      ),
      iothubName: pulumi.decodeInput(map['iothubName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
