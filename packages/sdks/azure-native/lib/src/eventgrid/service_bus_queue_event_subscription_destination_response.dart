import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping_response.dart';
import 'static_delivery_attribute_mapping_response.dart';

/// Information about the service bus destination for an event subscription.
class const ServiceBusQueueEventSubscriptionDestinationResponse({
  /// Delivery attribute details.
  final pulumi.Input<List<dynamic>?>? deliveryAttributeMappings,

  /// Type of the endpoint for the event subscription destination.
  /// Expected value is 'ServiceBusQueue'.
  required final pulumi.Input<String> endpointType,

  /// The Azure Resource Id that represents the endpoint of the Service Bus destination of an event subscription.
  final pulumi.Input<String?>? resourceId,
}) {
  /// Typed view of [deliveryAttributeMappings].
  pulumi.Output<
    List<
      ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
    >?
  >?
  get deliveryAttributeMappingsValue =>
      deliveryAttributeMappings?.toOutput().apply<
        List<
          ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
                  >(
                    items,
                    ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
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
sealed class ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
    item =>
      item,
    DynamicDeliveryAttributeMappingResponse item =>
      ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMappingResponse(
        item,
      ),
    StaticDeliveryAttributeMappingResponse item =>
      ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMappingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMappingResponse(
        DynamicDeliveryAttributeMappingResponse.fromMap(map),
      ),
    'Static' =>
      ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMappingResponse(
        StaticDeliveryAttributeMappingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion discriminator',
    ),
  };
}

final class const ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMappingResponse(
  final DynamicDeliveryAttributeMappingResponse value,
) extends
    ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMappingResponse(
  final StaticDeliveryAttributeMappingResponse value,
) extends
    ServiceBusQueueEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
