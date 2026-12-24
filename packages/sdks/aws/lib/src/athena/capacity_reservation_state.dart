// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_reservation_timeouts.dart';

/// Input properties used for looking up and filtering CapacityReservation resources.
class const CapacityReservationState({
  /// Number of data processing units currently allocated.
  final pulumi.Input<int?>? allocatedDpus,

  /// ARN of the Capacity Reservation.
  final pulumi.Input<String?>? arn,

  /// Name of the capacity reservation.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the capacity reservation.
  final pulumi.Input<String?>? status,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Number of data processing units requested. Must be at least `24` units.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? targetDpus,
  final pulumi.Input<CapacityReservationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedDpus': ?allocatedDpus,
      'arn': ?arn,
      'name': ?name,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetDpus': ?targetDpus,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityReservationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedDpus: pulumi.decodeOptionalInput(
        map['allocatedDpus'],
        pulumi.decodeInt,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDpus: pulumi.decodeOptionalInput(
        map['targetDpus'],
        pulumi.decodeInt,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CapacityReservationTimeouts.fromMap,
      ),
    );
  }
}
