// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GangSchedulingPolicy defines the parameters for gang scheduling.
class const GangSchedulingPolicyPatchSchedulingK8sIoV1alpha2({
  /// MinCount is the minimum number of pods that must be schedulable or scheduled at the same time for the scheduler to admit the entire group. It must be a positive integer.
  final pulumi.Input<int?>? minCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minCount': ?minCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minCount: pulumi.decodeOptionalInput(map['minCount'], pulumi.decodeInt),
    );
  }
}
