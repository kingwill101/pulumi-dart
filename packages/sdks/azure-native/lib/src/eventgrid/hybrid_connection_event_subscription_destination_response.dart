import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping_response.dart';
import 'static_delivery_attribute_mapping_response.dart';

/// Information about the HybridConnection destination for an event subscription.
class const HybridConnectionEventSubscriptionDestinationResponse({
  /// Delivery attribute details.
  final pulumi.Input<List<dynamic>?>? deliveryAttributeMappings,

  /// Type of the endpoint for the event subscription destination.
  /// Expected value is 'HybridConnection'.
  required final pulumi.Input<String> endpointType,

  /// The Azure Resource ID of an hybrid connection that is the destination of an event subscription.
  final pulumi.Input<String?>? resourceId,
}) {
  /// Typed view of [deliveryAttributeMappings].
  pulumi.Output<
    List<
      HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
    >?
  >?
  get deliveryAttributeMappingsValue =>
      deliveryAttributeMappings?.toOutput().apply<
        List<
          HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
                  >(
                    items,
                    HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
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
sealed class HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
    item =>
      item,
    DynamicDeliveryAttributeMappingResponse item =>
      HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMappingResponse(
        item,
      ),
    StaticDeliveryAttributeMappingResponse item =>
      HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMappingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMappingResponse(
        DynamicDeliveryAttributeMappingResponse.fromMap(map),
      ),
    'Static' =>
      HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMappingResponse(
        StaticDeliveryAttributeMappingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion discriminator',
    ),
  };
}

final class const HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMappingResponse(
  final DynamicDeliveryAttributeMappingResponse value,
) extends
    HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMappingResponse(
  final StaticDeliveryAttributeMappingResponse value,
) extends
    HybridConnectionEventSubscriptionDestinationResponseDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
