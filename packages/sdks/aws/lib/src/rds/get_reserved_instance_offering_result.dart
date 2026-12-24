// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReservedInstanceOffering.
class const GetReservedInstanceOfferingResult({
  /// Currency code for the reserved DB instance.
  final String? currencyCode,
  final String? dbInstanceClass,
  final int? duration,

  /// Fixed price charged for this reserved DB instance.
  final double? fixedPrice,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? multiAz,

  /// Unique identifier for the reservation.
  final String? offeringId,
  final String? offeringType,
  final String? productDescription,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currencyCode': ?currencyCode,
      'dbInstanceClass': ?dbInstanceClass,
      'duration': ?duration,
      'fixedPrice': ?fixedPrice,
      'id': ?id,
      'multiAz': ?multiAz,
      'offeringId': ?offeringId,
      'offeringType': ?offeringType,
      'productDescription': ?productDescription,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currencyCode: pulumi.decodeOptional(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      dbInstanceClass: pulumi.decodeOptional(
        map['dbInstanceClass'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeInt),
      fixedPrice: pulumi.decodeOptional(map['fixedPrice'], pulumi.decodeNumber),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      multiAz: pulumi.decodeOptional(map['multiAz'], pulumi.decodeBool),
      offeringId: pulumi.decodeOptional(map['offeringId'], pulumi.decodeString),
      offeringType: pulumi.decodeOptional(
        map['offeringType'],
        pulumi.decodeString,
      ),
      productDescription: pulumi.decodeOptional(
        map['productDescription'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
