// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The number of spokes that are in a particular state and associated with a given hub.
class const SpokeStateCountResponse({
  /// The total number of spokes that are in this state and associated with a given hub.
  required final pulumi.Input<String> count,

  /// The state of the spokes.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
