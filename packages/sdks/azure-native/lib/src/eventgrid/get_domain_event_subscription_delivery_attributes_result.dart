import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping_response.dart';
import 'static_delivery_attribute_mapping_response.dart';

/// Result data returned by getDomainEventSubscriptionDeliveryAttributes.
class const GetDomainEventSubscriptionDeliveryAttributesResult({
  /// A collection of DeliveryAttributeMapping
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<GetDomainEventSubscriptionDeliveryAttributesResultValueUnion>?
  get valueValue =>
      pulumi.decodeOptional<
        List<GetDomainEventSubscriptionDeliveryAttributesResultValueUnion>
      >(
        value,
        (items) =>
            pulumi.decodeList<
              GetDomainEventSubscriptionDeliveryAttributesResultValueUnion
            >(
              items,
              GetDomainEventSubscriptionDeliveryAttributesResultValueUnion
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
sealed class GetDomainEventSubscriptionDeliveryAttributesResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetDomainEventSubscriptionDeliveryAttributesResultValueUnion item => item,
    DynamicDeliveryAttributeMappingResponse item =>
      GetDomainEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
        item,
      ),
    StaticDeliveryAttributeMappingResponse item =>
      GetDomainEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetDomainEventSubscriptionDeliveryAttributesResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetDomainEventSubscriptionDeliveryAttributesResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      GetDomainEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
        DynamicDeliveryAttributeMappingResponse.fromMap(map),
      ),
    'Static' =>
      GetDomainEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
        StaticDeliveryAttributeMappingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetDomainEventSubscriptionDeliveryAttributesResultValueUnion discriminator',
    ),
  };
}

final class const GetDomainEventSubscriptionDeliveryAttributesResultValueUnionAsDynamicDeliveryAttributeMappingResponse(
  final DynamicDeliveryAttributeMappingResponse value,
) extends GetDomainEventSubscriptionDeliveryAttributesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const GetDomainEventSubscriptionDeliveryAttributesResultValueUnionAsStaticDeliveryAttributeMappingResponse(
  final StaticDeliveryAttributeMappingResponse value,
) extends GetDomainEventSubscriptionDeliveryAttributesResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
