// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the service bus topic destination for an event subscription.
class const ServiceBusTopicEventSubscriptionDestinationResponse({
  /// Delivery attribute details.
  final pulumi.Input<List<dynamic>?>? deliveryAttributeMappings,

  /// Type of the endpoint for the event subscription destination.
  /// Expected value is 'ServiceBusTopic'.
  required final pulumi.Input<String> endpointType,

  /// The Azure Resource Id that represents the endpoint of the Service Bus Topic destination of an event subscription.
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryAttributeMappings': ?deliveryAttributeMappings,
      'endpointType': endpointType,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryAttributeMappings: pulumi.decodeOptionalInput(
        map['deliveryAttributeMappings'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
