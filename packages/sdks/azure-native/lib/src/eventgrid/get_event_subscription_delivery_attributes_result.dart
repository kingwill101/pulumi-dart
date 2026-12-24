import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping_response.dart';
import 'static_delivery_attribute_mapping_response.dart';

/// Result data returned by getEventSubscriptionDeliveryAttributes.
class const GetEventSubscriptionDeliveryAttributesResult({
  /// A collection of DeliveryAttributeMapping
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<GetEventSubscriptionDeliveryAttributesResultValueUnion>?
  get valueValue =>
      pulumi.decodeOptional<
        List<GetEventSubscriptionDeliveryAttributesResultValueUnion>
      >(
        value,
        (items) => pulumi
            .decodeList<GetEventSubscriptionDeliveryAttributesResultValueUnion>(
              items,
              GetEventSubscriptionDeliveryAttributesResultValueUnion.fromValue,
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
sealed class GetEventSubscriptionDeliveryAttributesResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetEventSubscriptionDeliveryAttributesResultValueUnion item => item,
    DynamicDeliveryAttributeMappingResponse item =>
      GetEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
        item,
      ),
    StaticDeliveryAttributeMappingResponse item =>
      GetEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetEventSubscriptionDeliveryAttributesResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetEventSubscriptionDeliveryAttributesResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      GetEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
        DynamicDeliveryAttributeMappingResponse.fromMap(map),
      ),
    'Static' =>
      GetEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
        StaticDeliveryAttributeMappingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetEventSubscriptionDeliveryAttributesResultValueUnion discriminator',
    ),
  };
}

final class const GetEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
  final DynamicDeliveryAttributeMappingResponse value,
) extends GetEventSubscriptionDeliveryAttributesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const GetEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
  final StaticDeliveryAttributeMappingResponse value,
) extends GetEventSubscriptionDeliveryAttributesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
