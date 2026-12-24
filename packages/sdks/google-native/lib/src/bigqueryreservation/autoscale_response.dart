// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Auto scaling settings.
class const AutoscaleResponse({
  /// The slot capacity added to this reservation when autoscale happens. Will be between [0, max_slots].
  required final pulumi.Input<String> currentSlots,

  /// Number of slots to be scaled when needed.
  required final pulumi.Input<String> maxSlots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentSlots': currentSlots,
      'maxSlots': maxSlots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentSlots: pulumi.decodeInput(
        map['currentSlots'],
        pulumi.decodeString,
      ),
      maxSlots: pulumi.decodeInput(map['maxSlots'], pulumi.decodeString),
    );
  }
}
