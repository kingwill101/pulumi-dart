// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReservationAssignmentSchedulingPolicy({
  /// If present and &gt; 0, the reservation will attempt to limit the concurrency
  /// of jobs running for any particular project within it to the given value.
  final pulumi.Input<int?>? concurrency,

  /// If present and &gt; 0, the reservation will attempt to limit the slot
  /// consumption of queries running for any particular project within it to
  /// the given value.
  final pulumi.Input<int?>? maxSlots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrency': ?concurrency,
      'maxSlots': ?maxSlots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrency: pulumi.decodeOptionalInput(
        map['concurrency'],
        pulumi.decodeInt,
      ),
      maxSlots: pulumi.decodeOptionalInput(map['maxSlots'], pulumi.decodeInt),
    );
  }
}
