// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstancePlacementConfigPlacementSpecification({
  /// Number of instances in this placement item.
  required final pulumi.Input<int> instanceCount,

  /// UltraServer ID.
  final pulumi.Input<String?>? ultraServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': instanceCount,
      'ultraServerId': ?ultraServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      ultraServerId: pulumi.decodeOptionalInput(
        map['ultraServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
