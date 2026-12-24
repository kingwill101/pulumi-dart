// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The number of spokes in the hub that are inactive for this reason.
class const SpokeStateReasonCountResponse({
  /// The total number of spokes that are inactive for a particular reason and associated with a given hub.
  required final pulumi.Input<String> count,

  /// The reason that a spoke is inactive.
  required final pulumi.Input<String> stateReasonCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'stateReasonCode': stateReasonCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      stateReasonCode: pulumi.decodeInput(
        map['stateReasonCode'],
        pulumi.decodeString,
      ),
    );
  }
}
