// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobTrainingJobDefinitionHyperParameterTuningResourceConfigInstanceConfig({
  /// Number of instances.
  final pulumi.Input<int?>? instanceCount,

  /// Instance type.
  final pulumi.Input<String?>? instanceType,

  /// Volume size in GB.
  final pulumi.Input<int?>? volumeSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': ?instanceCount,
      'instanceType': ?instanceType,
      'volumeSizeInGb': ?volumeSizeInGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      volumeSizeInGb: pulumi.decodeOptionalInput(
        map['volumeSizeInGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
