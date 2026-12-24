// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_bus_authentication_response.dart';
import 'service_bus_brokered_message_properties_response.dart';

class const ServiceBusTopicMessageResponse({
  /// Gets or sets the Service Bus authentication.
  final pulumi.Input<ServiceBusAuthenticationResponse?>? authentication,

  /// Gets or sets the brokered message properties.
  final pulumi.Input<ServiceBusBrokeredMessagePropertiesResponse?>?
  brokeredMessageProperties,

  /// Gets or sets the custom message properties.
  final pulumi.Input<Map<String, String>?>? customMessageProperties,

  /// Gets or sets the message.
  final pulumi.Input<String?>? message,

  /// Gets or sets the namespace.
  final pulumi.Input<String?>? namespace,

  /// Gets or sets the topic path.
  final pulumi.Input<String?>? topicPath,

  /// Gets or sets the transport type.
  final pulumi.Input<String?>? transportType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBusAuthenticationResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'brokeredMessageProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBusBrokeredMessagePropertiesResponse,
            Map<String, dynamic>
          >(brokeredMessageProperties, (value) => value.toMap()),
      'customMessageProperties': ?customMessageProperties,
      'message': ?message,
      'namespace': ?namespace,
      'topicPath': ?topicPath,
      'transportType': ?transportType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        ServiceBusAuthenticationResponse.fromMap,
      ),
      brokeredMessageProperties: pulumi.decodeOptionalObjectInput(
        map['brokeredMessageProperties'],
        ServiceBusBrokeredMessagePropertiesResponse.fromMap,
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
      topicPath: pulumi.decodeOptionalInput(
        map['topicPath'],
        pulumi.decodeString,
      ),
      transportType: pulumi.decodeOptionalInput(
        map['transportType'],
        pulumi.decodeString,
      ),
    );
  }
}
