// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstanceGroup({
  /// Number of instances in the group.
  required final pulumi.Input<int> instanceCount,

  /// Name of the instance group.
  required final pulumi.Input<String> instanceGroupName,

  /// Instance type for the group.
  required final pulumi.Input<String> instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': instanceCount,
      'instanceGroupName': instanceGroupName,
      'instanceType': instanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      instanceGroupName: pulumi.decodeInput(
        map['instanceGroupName'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
