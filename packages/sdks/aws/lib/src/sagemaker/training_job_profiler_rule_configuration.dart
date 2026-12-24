// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobProfilerRuleConfiguration({
  /// Instance type to deploy for the profiler rule evaluation. Valid values are SageMaker AI processing instance types.
  final pulumi.Input<String?>? instanceType,

  /// Local path where profiler rule output is written.
  final pulumi.Input<String?>? localPath,

  /// Name of the profiler rule configuration. Must be between 1 and 256 characters.
  required final pulumi.Input<String> ruleConfigurationName,

  /// Docker image URI for the profiler rule evaluator.
  required final pulumi.Input<String> ruleEvaluatorImage,

  /// Map of parameters for the profiler rule. Maximum of 100 entries.
  final pulumi.Input<Map<String, String>?>? ruleParameters,

  /// S3 URI where profiler rule output is stored.
  final pulumi.Input<String?>? s3OutputPath,

  /// Size of the storage volume for the profiler rule evaluator, in GB.
  final pulumi.Input<int?>? volumeSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': ?instanceType,
      'localPath': ?localPath,
      'ruleConfigurationName': ruleConfigurationName,
      'ruleEvaluatorImage': ruleEvaluatorImage,
      'ruleParameters': ?ruleParameters,
      's3OutputPath': ?s3OutputPath,
      'volumeSizeInGb': ?volumeSizeInGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      localPath: pulumi.decodeOptionalInput(
        map['localPath'],
        pulumi.decodeString,
      ),
      ruleConfigurationName: pulumi.decodeInput(
        map['ruleConfigurationName'],
        pulumi.decodeString,
      ),
      ruleEvaluatorImage: pulumi.decodeInput(
        map['ruleEvaluatorImage'],
        pulumi.decodeString,
      ),
      ruleParameters: pulumi.decodeOptionalInput(
        map['ruleParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      s3OutputPath: pulumi.decodeOptionalInput(
        map['s3OutputPath'],
        pulumi.decodeString,
      ),
      volumeSizeInGb: pulumi.decodeOptionalInput(
        map['volumeSizeInGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
