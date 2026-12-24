// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReservationAutoscale({
  /// (Output)
  /// The slot capacity added to this reservation when autoscale happens. Will be between [0, maxSlots].
  final pulumi.Input<int?>? currentSlots,

  /// Number of slots to be scaled when needed.
  final pulumi.Input<int?>? maxSlots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentSlots': ?currentSlots,
      'maxSlots': ?maxSlots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentSlots: pulumi.decodeOptionalInput(
        map['currentSlots'],
        pulumi.decodeInt,
      ),
      maxSlots: pulumi.decodeOptionalInput(map['maxSlots'], pulumi.decodeInt),
    );
  }
}
