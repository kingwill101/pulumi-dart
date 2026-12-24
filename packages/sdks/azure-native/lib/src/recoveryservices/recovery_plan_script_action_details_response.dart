// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Recovery plan script action details.
class const RecoveryPlanScriptActionDetailsResponse({
  /// The fabric location.
  required final pulumi.Input<String> fabricLocation,

  /// Gets the type of action details (see RecoveryPlanActionDetailsTypes enum for possible values).
  /// Expected value is 'ScriptActionDetails'.
  required final pulumi.Input<String> instanceType,

  /// The script path.
  required final pulumi.Input<String> path,

  /// The script timeout.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricLocation': fabricLocation,
      'instanceType': instanceType,
      'path': path,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricLocation: pulumi.decodeInput(
        map['fabricLocation'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
