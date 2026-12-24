import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping.dart';
import 'static_delivery_attribute_mapping.dart';

/// Information about the service bus topic destination for an event subscription.
class const ServiceBusTopicEventSubscriptionDestination({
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
      ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    >?
  >?
  get deliveryAttributeMappingsValue =>
      deliveryAttributeMappings?.toOutput().apply<
        List<
          ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion
                  >(
                    items,
                    ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion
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
sealed class ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    item =>
      item,
    DynamicDeliveryAttributeMapping item =>
      ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
        item,
      ),
    StaticDeliveryAttributeMapping item =>
      ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
        DynamicDeliveryAttributeMapping.fromMap(map),
      ),
    'Static' =>
      ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
        StaticDeliveryAttributeMapping.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion discriminator',
    ),
  };
}

final class const ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
  final DynamicDeliveryAttributeMapping value,
) extends
    ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
  final StaticDeliveryAttributeMapping value,
) extends
    ServiceBusTopicEventSubscriptionDestinationDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
