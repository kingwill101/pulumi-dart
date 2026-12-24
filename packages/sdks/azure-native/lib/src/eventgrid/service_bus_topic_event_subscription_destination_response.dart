import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping_response.dart';
import 'static_delivery_attribute_mapping_response.dart';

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
  /// Typed view of [deliveryAttributeMappings].
  pulumi.Output<
    List<
      ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
    >?
  >?
  get deliveryAttributeMappingsValue =>
      deliveryAttributeMappings?.toOutput().apply<
        List<
          ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
                  >(
                    items,
                    ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
                        .fromValue,
                  ),
            ),
      );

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

/// Typed variants selected by the 'type' wire property.
sealed class ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
    item =>
      item,
    DynamicDeliveryAttributeMappingResponse item =>
      ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMappingResponse(
        item,
      ),
    StaticDeliveryAttributeMappingResponse item =>
      ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMappingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMappingResponse(
        DynamicDeliveryAttributeMappingResponse.fromMap(map),
      ),
    'Static' =>
      ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMappingResponse(
        StaticDeliveryAttributeMappingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion discriminator',
    ),
  };
}

final class const ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMappingResponse(
  final DynamicDeliveryAttributeMappingResponse value,
) extends
    ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMappingResponse(
  final StaticDeliveryAttributeMappingResponse value,
) extends
    ServiceBusTopicEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
