import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping.dart';
import 'static_delivery_attribute_mapping.dart';

/// Information about the azure function destination for an event subscription.
class AzureFunctionEventSubscriptionDestination {
  /// Delivery attribute details.
  final pulumi.Input<List<dynamic>?>? deliveryAttributeMappings;

  /// Type of the endpoint for the event subscription destination.
  /// Expected value is 'AzureFunction'.
  final pulumi.Input<String> endpointType;

  /// Maximum number of events per batch.
  final pulumi.Input<int?>? maxEventsPerBatch;

  /// Preferred batch size in Kilobytes.
  final pulumi.Input<int?>? preferredBatchSizeInKilobytes;

  /// The Azure Resource Id that represents the endpoint of the Azure Function destination of an event subscription.
  final pulumi.Input<String?>? resourceId;

  /// Creates a new [AzureFunctionEventSubscriptionDestination].
  /// [deliveryAttributeMappings] Delivery attribute details.
  /// [endpointType] Type of the endpoint for the event subscription destination.
  /// [maxEventsPerBatch] Maximum number of events per batch.
  /// [preferredBatchSizeInKilobytes] Preferred batch size in Kilobytes.
  /// [resourceId] The Azure Resource Id that represents the endpoint of the Azure Function destination of an event subscription.
  new({
    this.deliveryAttributeMappings,
    required this.endpointType,
    pulumi.Input<int?>? maxEventsPerBatch,
    pulumi.Input<int?>? preferredBatchSizeInKilobytes,
    this.resourceId,
  }) : maxEventsPerBatch = maxEventsPerBatch ?? pulumi.Input.fromValue(1),
       preferredBatchSizeInKilobytes =
           preferredBatchSizeInKilobytes ?? pulumi.Input.fromValue(64);

  /// Typed view of [deliveryAttributeMappings].
  pulumi.Output<
    List<
      AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    >?
  >?
  get deliveryAttributeMappingsValue =>
      deliveryAttributeMappings?.toOutput().apply<
        List<
          AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion
                  >(
                    items,
                    AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryAttributeMappings': ?deliveryAttributeMappings,
      'endpointType': endpointType,
      'maxEventsPerBatch': ?maxEventsPerBatch,
      'preferredBatchSizeInKilobytes': ?preferredBatchSizeInKilobytes,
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
      maxEventsPerBatch: pulumi.decodeOptionalInput(
        map['maxEventsPerBatch'],
        pulumi.decodeInt,
      ),
      preferredBatchSizeInKilobytes: pulumi.decodeOptionalInput(
        map['preferredBatchSizeInKilobytes'],
        pulumi.decodeInt,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    item =>
      item,
    DynamicDeliveryAttributeMapping item =>
      AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
        item,
      ),
    StaticDeliveryAttributeMapping item =>
      AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
        DynamicDeliveryAttributeMapping.fromMap(map),
      ),
    'Static' =>
      AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
        StaticDeliveryAttributeMapping.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion discriminator',
    ),
  };
}

final class const AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
  final DynamicDeliveryAttributeMapping value,
) extends
    AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
  final StaticDeliveryAttributeMapping value,
) extends
    AzureFunctionEventSubscriptionDestinationDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
