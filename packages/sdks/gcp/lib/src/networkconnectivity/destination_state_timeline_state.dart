// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DestinationStateTimelineState({
  /// (Output)
  /// Accompanies only the transient states, which include `ADDING`,
  /// `DELETING`, and `SUSPENDING`, to denote the time until which the
  /// transient state of the resource will be effective. For instance, if the
  /// state is `ADDING`, this field shows the time when the resource state
  /// transitions to `ACTIVE`.
  final pulumi.Input<String?>? effectiveTime,

  /// (Output)
  /// The state of the resource.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'effectiveTime': ?effectiveTime, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveTime: pulumi.decodeOptionalInput(
        map['effectiveTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
