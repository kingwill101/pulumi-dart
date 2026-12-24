// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_capacity_reservation_capacity_reservation_args_doc}
/// The set of arguments for CapacityReservation.
/// {@endtemplate}
/// {@macro pulumi_ec2_capacity_reservation_capacity_reservation_args_doc}
class const CapacityReservationArgs({
  /// The Availability Zone in which to create the Capacity Reservation.
  required final pulumi.Input<String> availabilityZone,

  /// Indicates whether the Capacity Reservation supports EBS-optimized instances.
  final pulumi.Input<bool?>? ebsOptimized,

  /// The date and time at which the Capacity Reservation expires. When a Capacity Reservation expires, the reserved capacity is released and you can no longer launch instances into it. Valid values: [RFC3339 time string](https://tools.ietf.org/html/rfc3339#section-5.8) (`YYYY-MM-DDTHH:MM:SSZ`)
  final pulumi.Input<String?>? endDate,

  /// Indicates the way in which the Capacity Reservation ends. Specify either `unlimited` or `limited`.
  final pulumi.Input<String?>? endDateType,

  /// Indicates whether the Capacity Reservation supports instances with temporary, block-level storage.
  final pulumi.Input<bool?>? ephemeralStorage,

  /// The number of instances for which to reserve capacity.
  required final pulumi.Input<int> instanceCount,

  /// Indicates the type of instance launches that the Capacity Reservation accepts. Specify either `open` or `targeted`.
  final pulumi.Input<String?>? instanceMatchCriteria,

  /// The type of operating system for which to reserve capacity. Valid options are `Linux/UNIX`, `Red Hat Enterprise Linux`, `SUSE Linux`, `Windows`, `Windows with SQL Server`, `Windows with SQL Server Enterprise`, `Windows with SQL Server Standard` or `Windows with SQL Server Web`.
  required final pulumi.Input<dynamic> instancePlatform,

  /// The instance type for which to reserve capacity.
  required final pulumi.Input<dynamic> instanceType,

  /// ARN of the Outpost on which to create the Capacity Reservation.
  final pulumi.Input<String?>? outpostArn,

  /// ARN of the cluster placement group in which to create the Capacity Reservation.
  final pulumi.Input<String?>? placementGroupArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Indicates the tenancy of the Capacity Reservation. Specify either `default` or `dedicated`.
  final pulumi.Input<dynamic>? tenancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': availabilityZone,
      'ebsOptimized': ?ebsOptimized,
      'endDate': ?endDate,
      'endDateType': ?endDateType,
      'ephemeralStorage': ?ephemeralStorage,
      'instanceCount': instanceCount,
      'instanceMatchCriteria': ?instanceMatchCriteria,
      'instancePlatform': instancePlatform,
      'instanceType': instanceType,
      'outpostArn': ?outpostArn,
      'placementGroupArn': ?placementGroupArn,
      'region': ?region,
      'tags': ?tags,
      'tenancy': ?tenancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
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
      ephemeralStorage: pulumi.decodeOptionalInput(
        map['ephemeralStorage'],
        pulumi.decodeBool,
      ),
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      instanceMatchCriteria: pulumi.decodeOptionalInput(
        map['instanceMatchCriteria'],
        pulumi.decodeString,
      ),
      instancePlatform: pulumi.decodeInput(
        map['instancePlatform'],
        (value) => value,
      ),
      instanceType: pulumi.decodeInput(map['instanceType'], (value) => value),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      placementGroupArn: pulumi.decodeOptionalInput(
        map['placementGroupArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenancy: pulumi.decodeOptionalInput(map['tenancy'], (value) => value),
    );
  }
}
