// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getReservedCacheNodeOffering.
class const GetReservedCacheNodeOfferingResult({
  final String? cacheNodeType,
  final String? duration,

  /// Fixed price charged for this reserved cache node.
  final double? fixedPrice,

  /// Unique identifier for the reservation.
  final String? offeringId,
  final String? offeringType,
  final String? productDescription,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNodeType': ?cacheNodeType,
      'duration': ?duration,
      'fixedPrice': ?fixedPrice,
      'offeringId': ?offeringId,
      'offeringType': ?offeringType,
      'productDescription': ?productDescription,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNodeType: pulumi.decodeOptional(
        map['cacheNodeType'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeString),
      fixedPrice: pulumi.decodeOptional(map['fixedPrice'], pulumi.decodeNumber),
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
