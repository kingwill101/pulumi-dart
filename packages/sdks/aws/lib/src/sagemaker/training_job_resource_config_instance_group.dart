// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobResourceConfigInstanceGroup({
  /// Number of instances in the group.
  final pulumi.Input<int?>? instanceCount,

  /// Name of the instance group.
  final pulumi.Input<String?>? instanceGroupName,

  /// ML compute instance type for the group.
  final pulumi.Input<String?>? instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': ?instanceCount,
      'instanceGroupName': ?instanceGroupName,
      'instanceType': ?instanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceGroupName: pulumi.decodeOptionalInput(
        map['instanceGroupName'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
