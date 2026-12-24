// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalVmExtensionPolicyRolloutOperationRolloutStatusPreviousRolloutLocationRolloutStatus({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> locationName,

  /// The state of the location rollout.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'locationName': locationName, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationName: pulumi.decodeInput(
        map['locationName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
