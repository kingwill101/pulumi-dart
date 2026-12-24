// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCapacityBlockOffering.
class const GetCapacityBlockOfferingResult({
  /// The Availability Zone in which to create the Capacity Reservation.
  final String? availabilityZone,

  /// The Capacity Block Reservation ID.
  final String? capacityBlockOfferingId,
  final int? capacityDurationHours,

  /// The currency of the payment for the Capacity Block.
  final String? currencyCode,
  final String? endDateRange,
  final int? instanceCount,
  final String? instanceType,
  final String? region,
  final String? startDateRange,

  /// Indicates the tenancy of the Capacity Reservation. Specify either `default` or `dedicated`.
  final String? tenancy,

  /// The total price to be paid up front.
  final String? upfrontFee,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'capacityBlockOfferingId': ?capacityBlockOfferingId,
      'capacityDurationHours': ?capacityDurationHours,
      'currencyCode': ?currencyCode,
      'endDateRange': ?endDateRange,
      'instanceCount': ?instanceCount,
      'instanceType': ?instanceType,
      'region': ?region,
      'startDateRange': ?startDateRange,
      'tenancy': ?tenancy,
      'upfrontFee': ?upfrontFee,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      capacityBlockOfferingId: pulumi.decodeOptional(
        map['capacityBlockOfferingId'],
        pulumi.decodeString,
      ),
      capacityDurationHours: pulumi.decodeOptional(
        map['capacityDurationHours'],
        pulumi.decodeInt,
      ),
      currencyCode: pulumi.decodeOptional(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      endDateRange: pulumi.decodeOptional(
        map['endDateRange'],
        pulumi.decodeString,
      ),
      instanceCount: pulumi.decodeOptional(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      startDateRange: pulumi.decodeOptional(
        map['startDateRange'],
        pulumi.decodeString,
      ),
      tenancy: pulumi.decodeOptional(map['tenancy'], pulumi.decodeString),
      upfrontFee: pulumi.decodeOptional(map['upfrontFee'], pulumi.decodeString),
    );
  }
}
