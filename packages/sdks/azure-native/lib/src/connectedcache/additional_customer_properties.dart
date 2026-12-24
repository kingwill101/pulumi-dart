// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model representing customer for connected cache resource
class const AdditionalCustomerProperties({
  /// Customer resource Asn (autonomous system number).
  final pulumi.Input<String?>? customerAsn,

  /// Customer resource contact email.
  final pulumi.Input<String?>? customerEmail,

  /// Customer resource entitlement expiration date string.
  final pulumi.Input<String?>? customerEntitlementExpiration,

  /// Customer resource entitlement Sku Guid.
  final pulumi.Input<String?>? customerEntitlementSkuGuid,

  /// Customer resource entitlement Sku Id.
  final pulumi.Input<String?>? customerEntitlementSkuId,

  /// Customer resource entitlement Sku name.
  final pulumi.Input<String?>? customerEntitlementSkuName,

  /// Customer resource transit Asn (autonomous system number).
  final pulumi.Input<String?>? customerTransitAsn,

  /// Customer resource transit state.
  final pulumi.Input<dynamic>? customerTransitState,

  /// Optional property #1 of Mcc response object.
  final pulumi.Input<String?>? optionalProperty1,

  /// Optional property #2 of Mcc response object.
  final pulumi.Input<String?>? optionalProperty2,

  /// Optional property #3 of Mcc response object.
  final pulumi.Input<String?>? optionalProperty3,

  /// Optional property #4 of Mcc response object.
  final pulumi.Input<String?>? optionalProperty4,

  /// Optional property #5 of Mcc response object.
  final pulumi.Input<String?>? optionalProperty5,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerAsn': ?customerAsn,
      'customerEmail': ?customerEmail,
      'customerEntitlementExpiration': ?customerEntitlementExpiration,
      'customerEntitlementSkuGuid': ?customerEntitlementSkuGuid,
      'customerEntitlementSkuId': ?customerEntitlementSkuId,
      'customerEntitlementSkuName': ?customerEntitlementSkuName,
      'customerTransitAsn': ?customerTransitAsn,
      'customerTransitState': ?customerTransitState,
      'optionalProperty1': ?optionalProperty1,
      'optionalProperty2': ?optionalProperty2,
      'optionalProperty3': ?optionalProperty3,
      'optionalProperty4': ?optionalProperty4,
      'optionalProperty5': ?optionalProperty5,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerAsn: pulumi.decodeOptionalInput(
        map['customerAsn'],
        pulumi.decodeString,
      ),
      customerEmail: pulumi.decodeOptionalInput(
        map['customerEmail'],
        pulumi.decodeString,
      ),
      customerEntitlementExpiration: pulumi.decodeOptionalInput(
        map['customerEntitlementExpiration'],
        pulumi.decodeString,
      ),
      customerEntitlementSkuGuid: pulumi.decodeOptionalInput(
        map['customerEntitlementSkuGuid'],
        pulumi.decodeString,
      ),
      customerEntitlementSkuId: pulumi.decodeOptionalInput(
        map['customerEntitlementSkuId'],
        pulumi.decodeString,
      ),
      customerEntitlementSkuName: pulumi.decodeOptionalInput(
        map['customerEntitlementSkuName'],
        pulumi.decodeString,
      ),
      customerTransitAsn: pulumi.decodeOptionalInput(
        map['customerTransitAsn'],
        pulumi.decodeString,
      ),
      customerTransitState: pulumi.decodeOptionalInput(
        map['customerTransitState'],
        (value) => value,
      ),
      optionalProperty1: pulumi.decodeOptionalInput(
        map['optionalProperty1'],
        pulumi.decodeString,
      ),
      optionalProperty2: pulumi.decodeOptionalInput(
        map['optionalProperty2'],
        pulumi.decodeString,
      ),
      optionalProperty3: pulumi.decodeOptionalInput(
        map['optionalProperty3'],
        pulumi.decodeString,
      ),
      optionalProperty4: pulumi.decodeOptionalInput(
        map['optionalProperty4'],
        pulumi.decodeString,
      ),
      optionalProperty5: pulumi.decodeOptionalInput(
        map['optionalProperty5'],
        pulumi.decodeString,
      ),
    );
  }
}
