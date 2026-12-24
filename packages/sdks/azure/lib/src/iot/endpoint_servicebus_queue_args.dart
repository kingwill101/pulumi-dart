// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_endpoint_servicebus_queue_endpoint_servicebus_queue_args_doc}
/// The set of arguments for EndpointServicebusQueue.
/// {@endtemplate}
/// {@macro pulumi_iot_endpoint_servicebus_queue_endpoint_servicebus_queue_args_doc}
class const EndpointServicebusQueueArgs({
  /// Type used to authenticate against the Service Bus Queue endpoint. Possible values are `keyBased` and `identityBased`. Defaults to `keyBased`.
  final pulumi.Input<String?>? authenticationType,

  /// The connection string for the endpoint. This attribute can only be specified and is mandatory when `authenticationType` is `keyBased`.
  final pulumi.Input<String?>? connectionString,

  /// URI of the Service Bus endpoint. This attribute can only be specified and is mandatory when `authenticationType` is `identityBased`.
  final pulumi.Input<String?>? endpointUri,

  /// Name of the Service Bus Queue. This attribute can only be specified and is mandatory when `authenticationType` is `identityBased`.
  final pulumi.Input<String?>? entityPath,

  /// ID of the User Managed Identity used to authenticate against the Service Bus Queue endpoint.
  ///
  /// &gt; **Note:** `identityId` can only be specified when `authenticationType` is `identityBased`. It must be one of the `identityIds` of the Iot Hub. If not specified when `authenticationType` is `identityBased`, System Assigned Managed Identity of the Iot Hub will be used.
  final pulumi.Input<String?>? identityId,

  /// The IoTHub ID for the endpoint. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iothubId,

  /// The name of the endpoint. The name must be unique across endpoint types. The following names are reserved: `events`, `operationsMonitoringEvents`, `fileNotifications` and `$default`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group under which the Service Bus Queue has been created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The subscription ID for the endpoint.
  ///
  /// &gt; **Note:** When `subscriptionId` isn't specified it will be set to the subscription ID of the IoT Hub resource.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'connectionString': ?connectionString,
      'endpointUri': ?endpointUri,
      'entityPath': ?entityPath,
      'identityId': ?identityId,
      'iothubId': iothubId,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      entityPath: pulumi.decodeOptionalInput(
        map['entityPath'],
        pulumi.decodeString,
      ),
      identityId: pulumi.decodeOptionalInput(
        map['identityId'],
        pulumi.decodeString,
      ),
      iothubId: pulumi.decodeInput(map['iothubId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
