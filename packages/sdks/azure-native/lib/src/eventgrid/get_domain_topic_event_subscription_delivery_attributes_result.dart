import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping_response.dart';
import 'static_delivery_attribute_mapping_response.dart';

/// Result data returned by getDomainTopicEventSubscriptionDeliveryAttributes.
class const GetDomainTopicEventSubscriptionDeliveryAttributesResult({
  /// A collection of DeliveryAttributeMapping
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion>?
  get valueValue =>
      pulumi.decodeOptional<
        List<GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion>
      >(
        value,
        (items) =>
            pulumi.decodeList<
              GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion
            >(
              items,
              GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion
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
sealed class GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion item =>
      item,
    DynamicDeliveryAttributeMappingResponse item =>
      GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
        item,
      ),
    StaticDeliveryAttributeMappingResponse item =>
      GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
        DynamicDeliveryAttributeMappingResponse.fromMap(map),
      ),
    'Static' =>
      GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
        StaticDeliveryAttributeMappingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion discriminator',
    ),
  };
}

final class const GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
  final DynamicDeliveryAttributeMappingResponse value,
) extends GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
  final StaticDeliveryAttributeMappingResponse value,
) extends GetDomainTopicEventSubscriptionDeliveryAttributesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
