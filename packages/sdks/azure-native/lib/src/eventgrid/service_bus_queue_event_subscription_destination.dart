import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping.dart';
import 'static_delivery_attribute_mapping.dart';

/// Information about the service bus destination for an event subscription.
class const ServiceBusQueueEventSubscriptionDestination({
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
      ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    >?
  >?
  get deliveryAttributeMappingsValue =>
      deliveryAttributeMappings?.toOutput().apply<
        List<
          ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion
                  >(
                    items,
                    ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion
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
sealed class ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    item =>
      item,
    DynamicDeliveryAttributeMapping item =>
      ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
        item,
      ),
    StaticDeliveryAttributeMapping item =>
      ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
        DynamicDeliveryAttributeMapping.fromMap(map),
      ),
    'Static' =>
      ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
        StaticDeliveryAttributeMapping.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion discriminator',
    ),
  };
}

final class const ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
  final DynamicDeliveryAttributeMapping value,
) extends
    ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
  final StaticDeliveryAttributeMapping value,
) extends
    ServiceBusQueueEventSubscriptionDestinationDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
