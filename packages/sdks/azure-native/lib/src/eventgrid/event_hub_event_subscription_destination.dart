import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping.dart';
import 'static_delivery_attribute_mapping.dart';

/// Information about the event hub destination for an event subscription.
class const EventHubEventSubscriptionDestination({
  /// Delivery attribute details.
  final pulumi.Input<List<dynamic>?>? deliveryAttributeMappings,

  /// Type of the endpoint for the event subscription destination.
  /// Expected value is 'EventHub'.
  required final pulumi.Input<String> endpointType,

  /// The Azure Resource Id that represents the endpoint of an Event Hub destination of an event subscription.
  final pulumi.Input<String?>? resourceId,
}) {
  /// Typed view of [deliveryAttributeMappings].
  pulumi.Output<
    List<EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion>?
  >?
  get deliveryAttributeMappingsValue =>
      deliveryAttributeMappings?.toOutput().apply<
        List<
          EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion
                  >(
                    items,
                    EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion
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
sealed class EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion item =>
      item,
    DynamicDeliveryAttributeMapping item =>
      EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
        item,
      ),
    StaticDeliveryAttributeMapping item =>
      EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
        DynamicDeliveryAttributeMapping.fromMap(map),
      ),
    'Static' =>
      EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
        StaticDeliveryAttributeMapping.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion discriminator',
    ),
  };
}

final class const EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
  final DynamicDeliveryAttributeMapping value,
) extends EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
  final StaticDeliveryAttributeMapping value,
) extends EventHubEventSubscriptionDestinationDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
