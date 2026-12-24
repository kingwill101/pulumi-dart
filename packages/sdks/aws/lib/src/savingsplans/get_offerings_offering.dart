// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_offerings_offering_property.dart';

class const GetOfferingsOffering({
  /// Currency.
  required final pulumi.Input<String> currency,

  /// Description.
  required final pulumi.Input<String> description,

  /// Duration, in seconds.
  required final pulumi.Input<int> durationSeconds,

  /// Offering ID.
  required final pulumi.Input<String> offeringId,

  /// Operation.
  required final pulumi.Input<String> operation,

  /// Payment option.
  required final pulumi.Input<String> paymentOption,

  /// Plan type.
  required final pulumi.Input<String> planType,

  /// List of product types.
  required final pulumi.Input<List<String>> productTypes,

  /// List of properties. See `properties` Attribute Reference.
  required final pulumi.Input<List<GetOfferingsOfferingProperty>> properties,

  /// Service code.
  required final pulumi.Input<String> serviceCode,

  /// Usage type.
  required final pulumi.Input<String> usageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currency': currency,
      'description': description,
      'durationSeconds': durationSeconds,
      'offeringId': offeringId,
      'operation': operation,
      'paymentOption': paymentOption,
      'planType': planType,
      'productTypes': productTypes,
      'properties':
          pulumi.Input.mapInputValue<
            List<GetOfferingsOfferingProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GetOfferingsOfferingProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceCode': serviceCode,
      'usageType': usageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currency: pulumi.decodeInput(map['currency'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      durationSeconds: pulumi.decodeInput(
        map['durationSeconds'],
        pulumi.decodeInt,
      ),
      offeringId: pulumi.decodeInput(map['offeringId'], pulumi.decodeString),
      operation: pulumi.decodeInput(map['operation'], pulumi.decodeString),
      paymentOption: pulumi.decodeInput(
        map['paymentOption'],
        pulumi.decodeString,
      ),
      planType: pulumi.decodeInput(map['planType'], pulumi.decodeString),
      productTypes: pulumi.decodeInput(
        map['productTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOfferingsOfferingProperty.fromMap,
        ),
      ),
      serviceCode: pulumi.decodeInput(map['serviceCode'], pulumi.decodeString),
      usageType: pulumi.decodeInput(map['usageType'], pulumi.decodeString),
    );
  }
}
