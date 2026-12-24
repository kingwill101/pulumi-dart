// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy that dictates the behavior for the task after it completes successfully.
class const GoogleCloudIntegrationsV1alphaSuccessPolicyResponse({
  /// State to which the execution snapshot status will be set if the task succeeds.
  required final pulumi.Input<String> finalState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'finalState': finalState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      finalState: pulumi.decodeInput(map['finalState'], pulumi.decodeString),
    );
  }
}
