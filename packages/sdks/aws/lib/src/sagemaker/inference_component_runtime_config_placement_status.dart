// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InferenceComponentRuntimeConfigPlacementStatus({
  /// Number of copies placed on this instance type.
  required final pulumi.Input<int> currentCopyCount,

  /// Instance type on which the copies are placed.
  required final pulumi.Input<String> instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentCopyCount': currentCopyCount,
      'instanceType': instanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentCopyCount: pulumi.decodeInput(
        map['currentCopyCount'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
