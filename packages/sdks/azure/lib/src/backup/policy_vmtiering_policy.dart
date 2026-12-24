// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_vmtiering_policy_archived_restore_point.dart';

class const PolicyVMTieringPolicy({
  /// An `archivedRestorePoint` block as defined below.
  required final pulumi.Input<PolicyVMTieringPolicyArchivedRestorePoint>
  archivedRestorePoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archivedRestorePoint':
          pulumi.Input.mapInputValue<
            PolicyVMTieringPolicyArchivedRestorePoint,
            Map<String, dynamic>
          >(archivedRestorePoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archivedRestorePoint: pulumi.decodeObjectInput(
        map['archivedRestorePoint'],
        PolicyVMTieringPolicyArchivedRestorePoint.fromMap,
      ),
    );
  }
}
