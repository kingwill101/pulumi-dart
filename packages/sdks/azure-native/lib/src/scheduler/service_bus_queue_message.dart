// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_bus_authentication.dart';
import 'service_bus_brokered_message_properties.dart';
import 'service_bus_transport_type.dart';

class const ServiceBusQueueMessage({
  /// Gets or sets the Service Bus authentication.
  final pulumi.Input<ServiceBusAuthentication?>? authentication,

  /// Gets or sets the brokered message properties.
  final pulumi.Input<ServiceBusBrokeredMessageProperties?>?
  brokeredMessageProperties,

  /// Gets or sets the custom message properties.
  final pulumi.Input<Map<String, String>?>? customMessageProperties,

  /// Gets or sets the message.
  final pulumi.Input<String?>? message,

  /// Gets or sets the namespace.
  final pulumi.Input<String?>? namespace,

  /// Gets or sets the queue name.
  final pulumi.Input<String?>? queueName,

  /// Gets or sets the transport type.
  final pulumi.Input<ServiceBusTransportType?>? transportType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBusAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'brokeredMessageProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBusBrokeredMessageProperties,
            Map<String, dynamic>
          >(brokeredMessageProperties, (value) => value.toMap()),
      'customMessageProperties': ?customMessageProperties,
      'message': ?message,
      'namespace': ?namespace,
      'queueName': ?queueName,
      'transportType':
          ?pulumi.Input.mapOptionalInputValue<ServiceBusTransportType, String>(
            transportType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        ServiceBusAuthentication.fromMap,
      ),
      brokeredMessageProperties: pulumi.decodeOptionalObjectInput(
        map['brokeredMessageProperties'],
        ServiceBusBrokeredMessageProperties.fromMap,
      ),
      customMessageProperties: pulumi.decodeOptionalInput(
        map['customMessageProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
      transportType: pulumi.decodeEnumOptionalInput(
        map['transportType'],
        ServiceBusTransportType.fromValue,
      ),
    );
  }
}
