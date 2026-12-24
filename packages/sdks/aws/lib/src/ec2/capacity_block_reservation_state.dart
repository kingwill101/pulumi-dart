// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_block_reservation_timeouts.dart';

/// Input properties used for looking up and filtering CapacityBlockReservation resources.
class const CapacityBlockReservationState({
  /// The ARN of the reservation.
  final pulumi.Input<String?>? arn,

  /// The Availability Zone in which to create the Capacity Block Reservation.
  final pulumi.Input<String?>? availabilityZone,

  /// The Capacity Block Reservation ID.
  final pulumi.Input<String?>? capacityBlockOfferingId,

  /// The date and time at which the Capacity Block Reservation was created.
  final pulumi.Input<String?>? createdDate,

  /// Indicates whether the Capacity Reservation supports EBS-optimized instances.
  final pulumi.Input<bool?>? ebsOptimized,

  /// The date and time at which the Capacity Block Reservation expires. When a Capacity Block Reservation expires, the reserved capacity is released and you can no longer launch instances into it. Valid values: [RFC3339 time string](https://tools.ietf.org/html/rfc3339#section-5.8) (`YYYY-MM-DDTHH:MM:SSZ`)
  final pulumi.Input<String?>? endDate,

  /// Indicates the way in which the Capacity Reservation ends.
  final pulumi.Input<String?>? endDateType,

  /// The number of instances for which to reserve capacity.
  /// This value will not be set until the Capacity Block Reservation is active.
  /// The requested instance count is set in the tag `aws:ec2capacityreservation:incrementalRequestedQuantity`.
  final pulumi.Input<int?>? instanceCount,

  /// The type of operating system for which to reserve capacity. Valid options are `Linux/UNIX`, `Red Hat Enterprise Linux`, `SUSE Linux`, `Windows`, `Windows with SQL Server`, `Windows with SQL Server Enterprise`, `Windows with SQL Server Standard` or `Windows with SQL Server Web`.
  final pulumi.Input<String?>? instancePlatform,

  /// The instance type for which to reserve capacity.
  final pulumi.Input<String?>? instanceType,

  /// The ARN of the Outpost on which to create the Capacity Block Reservation.
  final pulumi.Input<String?>? outpostArn,

  /// The ARN of the placement group in which to create the Capacity Block Reservation.
  final pulumi.Input<String?>? placementGroupArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The type of Capacity Reservation.
  final pulumi.Input<String?>? reservationType,

  /// The date and time at which the Capacity Block Reservation starts. Valid values: [RFC3339 time string](https://tools.ietf.org/html/rfc3339#section-5.8) (`YYYY-MM-DDTHH:MM:SSZ`)
  final pulumi.Input<String?>? startDate,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Indicates the tenancy of the Capacity Block Reservation. Specify either `default` or `dedicated`.
  final pulumi.Input<String?>? tenancy,
  final pulumi.Input<CapacityBlockReservationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'capacityBlockOfferingId': ?capacityBlockOfferingId,
      'createdDate': ?createdDate,
      'ebsOptimized': ?ebsOptimized,
      'endDate': ?endDate,
      'endDateType': ?endDateType,
      'instanceCount': ?instanceCount,
      'instancePlatform': ?instancePlatform,
      'instanceType': ?instanceType,
      'outpostArn': ?outpostArn,
      'placementGroupArn': ?placementGroupArn,
      'region': ?region,
      'reservationType': ?reservationType,
      'startDate': ?startDate,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tenancy': ?tenancy,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityBlockReservationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      capacityBlockOfferingId: pulumi.decodeOptionalInput(
        map['capacityBlockOfferingId'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      ebsOptimized: pulumi.decodeOptionalInput(
        map['ebsOptimized'],
        pulumi.decodeBool,
      ),
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      endDateType: pulumi.decodeOptionalInput(
        map['endDateType'],
        pulumi.decodeString,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instancePlatform: pulumi.decodeOptionalInput(
        map['instancePlatform'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      placementGroupArn: pulumi.decodeOptionalInput(
        map['placementGroupArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservationType: pulumi.decodeOptionalInput(
        map['reservationType'],
        pulumi.decodeString,
      ),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenancy: pulumi.decodeOptionalInput(map['tenancy'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CapacityBlockReservationTimeouts.fromMap,
      ),
    );
  }
}
