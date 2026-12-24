// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_capacity_block_reservation_commitment_info.dart';
import 'get_capacity_block_reservation_filter.dart';
import 'get_capacity_block_reservation_interruptible_capacity_allocation.dart';
import 'get_capacity_block_reservation_interruption_info.dart';

/// Result data returned by getCapacityBlockReservation.
class const GetCapacityBlockReservationResult({
  /// ARN of the Capacity Block reservation.
  final String? arn,

  /// Availability Zone in which the capacity is reserved.
  final String? availabilityZone,

  /// ID of the Availability Zone in which the capacity is reserved.
  final String? availabilityZoneId,

  /// Remaining capacity, indicating the number of instances that can still be launched into the Capacity Block reservation.
  final int? availableInstanceCount,

  /// ID of the underlying Capacity Block.
  final String? capacityBlockId,

  /// Information about your commitment for a future-dated Capacity Block reservation. See `commitmentInfo` Attribute Reference below.
  final GetCapacityBlockReservationCommitmentInfo? commitmentInfo,

  /// Date and time the Capacity Block reservation was created in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final String? createdDate,

  /// Delivery method for a future-dated Capacity Block reservation. Either `fixed` or `incremental`.
  final String? deliveryPreference,

  /// Whether the Capacity Block reservation supports EBS-optimized instances.
  final bool? ebsOptimized,

  /// Date and time the Capacity Block reservation expires in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final String? endDate,

  /// End type of the Capacity Block reservation. Either `limited` or `unlimited`.
  final String? endDateType,
  final List<GetCapacityBlockReservationFilter>? filters,
  final String? id,

  /// Number of instances allocated as interruptible capacity within the Capacity Block reservation.
  final int? instanceCount,

  /// Type of instance launches that the Capacity Block accepts. Either `open` or `targeted`.
  final String? instanceMatchCriteria,

  /// Operating system platform for which the Capacity Block reserves capacity.
  final String? instancePlatform,

  /// Instance type for which the Capacity Block reserves capacity.
  final String? instanceType,

  /// Information about the interruptible capacity allocation, if applicable. See `interruptibleCapacityAllocation` Attribute Reference below.
  final GetCapacityBlockReservationInterruptibleCapacityAllocation?
  interruptibleCapacityAllocation,

  /// Information about an interrupted Capacity Block reservation, if applicable. See `interruptionInfo` Attribute Reference below.
  final GetCapacityBlockReservationInterruptionInfo? interruptionInfo,

  /// ARN of the Outpost on which the Capacity Block was created, if applicable.
  final String? outpostArn,

  /// ID of the AWS account that owns the Capacity Block reservation.
  final String? ownerId,

  /// ARN of the cluster placement group in which the Capacity Block was created, if applicable.
  final String? placementGroupArn,
  final String? region,

  /// Type of Capacity Reservation. Always `capacity-block` for this data source.
  final String? reservationType,

  /// Date and time the Capacity Block reservation was started in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final String? startDate,

  /// Current state of the Capacity Block reservation. One of `active`, `expired`, `cancelled`, `pending`, `failed`, `scheduled`, `payment-pending`, `payment-failed`, or `assessing`.
  final String? state,

  /// Map of tags assigned to the Capacity Block reservation.
  final Map<String, String>? tags,

  /// Tenancy of the Capacity Block. Either `default` or `dedicated`.
  final String? tenancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'availableInstanceCount': ?availableInstanceCount,
      'capacityBlockId': ?capacityBlockId,
      'commitmentInfo': ?commitmentInfo?.toMap(),
      'createdDate': ?createdDate,
      'deliveryPreference': ?deliveryPreference,
      'ebsOptimized': ?ebsOptimized,
      'endDate': ?endDate,
      'endDateType': ?endDateType,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCapacityBlockReservationFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceCount': ?instanceCount,
      'instanceMatchCriteria': ?instanceMatchCriteria,
      'instancePlatform': ?instancePlatform,
      'instanceType': ?instanceType,
      'interruptibleCapacityAllocation': ?interruptibleCapacityAllocation
          ?.toMap(),
      'interruptionInfo': ?interruptionInfo?.toMap(),
      'outpostArn': ?outpostArn,
      'ownerId': ?ownerId,
      'placementGroupArn': ?placementGroupArn,
      'region': ?region,
      'reservationType': ?reservationType,
      'startDate': ?startDate,
      'state': ?state,
      'tags': ?tags,
      'tenancy': ?tenancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availableInstanceCount: pulumi.decodeOptional(
        map['availableInstanceCount'],
        pulumi.decodeInt,
      ),
      capacityBlockId: pulumi.decodeOptional(
        map['capacityBlockId'],
        pulumi.decodeString,
      ),
      commitmentInfo: pulumi.decodeNullableObject(
        map['commitmentInfo'],
        GetCapacityBlockReservationCommitmentInfo.fromMap,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      deliveryPreference: pulumi.decodeOptional(
        map['deliveryPreference'],
        pulumi.decodeString,
      ),
      ebsOptimized: pulumi.decodeOptional(
        map['ebsOptimized'],
        pulumi.decodeBool,
      ),
      endDate: pulumi.decodeOptional(map['endDate'], pulumi.decodeString),
      endDateType: pulumi.decodeOptional(
        map['endDateType'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCapacityBlockReservationFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceCount: pulumi.decodeOptional(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceMatchCriteria: pulumi.decodeOptional(
        map['instanceMatchCriteria'],
        pulumi.decodeString,
      ),
      instancePlatform: pulumi.decodeOptional(
        map['instancePlatform'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      interruptibleCapacityAllocation: pulumi.decodeNullableObject(
        map['interruptibleCapacityAllocation'],
        GetCapacityBlockReservationInterruptibleCapacityAllocation.fromMap,
      ),
      interruptionInfo: pulumi.decodeNullableObject(
        map['interruptionInfo'],
        GetCapacityBlockReservationInterruptionInfo.fromMap,
      ),
      outpostArn: pulumi.decodeOptional(map['outpostArn'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      placementGroupArn: pulumi.decodeOptional(
        map['placementGroupArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      reservationType: pulumi.decodeOptional(
        map['reservationType'],
        pulumi.decodeString,
      ),
      startDate: pulumi.decodeOptional(map['startDate'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenancy: pulumi.decodeOptional(map['tenancy'], pulumi.decodeString),
    );
  }
}
