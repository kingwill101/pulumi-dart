// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RolloutPlanWaveValidationTimeBasedValidationMetadata({
  /// The duration that the system waits in between waves. This wait starts
  /// after all changes in the wave are rolled out.
  final pulumi.Input<String?>? waitDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'waitDuration': ?waitDuration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      waitDuration: pulumi.decodeOptionalInput(
        map['waitDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
