import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping_response.dart';
import 'static_delivery_attribute_mapping_response.dart';

/// Result data returned by getSystemTopicEventSubscriptionDeliveryAttributes.
class const GetSystemTopicEventSubscriptionDeliveryAttributesResult({
  /// A collection of DeliveryAttributeMapping
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion>?
  get valueValue =>
      pulumi.decodeOptional<
        List<GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion>
      >(
        value,
        (items) =>
            pulumi.decodeList<
              GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion
            >(
              items,
              GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion
                  .fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion item =>
      item,
    DynamicDeliveryAttributeMappingResponse item =>
      GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
        item,
      ),
    StaticDeliveryAttributeMappingResponse item =>
      GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
        DynamicDeliveryAttributeMappingResponse.fromMap(map),
      ),
    'Static' =>
      GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
        StaticDeliveryAttributeMappingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion discriminator',
    ),
  };
}

final class const GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
  final DynamicDeliveryAttributeMappingResponse value,
) extends GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
  final StaticDeliveryAttributeMappingResponse value,
) extends GetSystemTopicEventSubscriptionDeliveryAttributesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
