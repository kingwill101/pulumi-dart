import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping_response.dart';
import 'static_delivery_attribute_mapping_response.dart';

/// Result data returned by getPartnerTopicEventSubscriptionDeliveryAttributes.
class const GetPartnerTopicEventSubscriptionDeliveryAttributesResult({
  /// A collection of DeliveryAttributeMapping
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion>?
  get valueValue =>
      pulumi.decodeOptional<
        List<GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion>
      >(
        value,
        (items) =>
            pulumi.decodeList<
              GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion
            >(
              items,
              GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion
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
sealed class GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion item =>
      item,
    DynamicDeliveryAttributeMappingResponse item =>
      GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
        item,
      ),
    StaticDeliveryAttributeMappingResponse item =>
      GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
        DynamicDeliveryAttributeMappingResponse.fromMap(map),
      ),
    'Static' =>
      GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
        StaticDeliveryAttributeMappingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion discriminator',
    ),
  };
}

final class const GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
  final DynamicDeliveryAttributeMappingResponse value,
) extends GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
  final StaticDeliveryAttributeMappingResponse value,
) extends GetPartnerTopicEventSubscriptionDeliveryAttributesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
