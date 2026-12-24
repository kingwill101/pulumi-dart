// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobServerlessJobConfig({
  /// Whether to accept the model EULA.
  final pulumi.Input<bool?>? acceptEula,

  /// ARN of the base foundation model from the SageMaker AI Public Hub.
  required final pulumi.Input<String> baseModelArn,

  /// Customization technique to apply. Valid values: `FINE_TUNING`, `DOMAIN_ADAPTION`.
  final pulumi.Input<String?>? customizationTechnique,

  /// Evaluation type. Valid values: `AUTOMATIC`, `HUMAN`, `NONE`.
  final pulumi.Input<String?>? evaluationType,

  /// ARN of the evaluator.
  final pulumi.Input<String?>? evaluatorArn,

  /// Serverless job type. Valid values: `FINE_TUNING`, `EVALUATION`, `DISTILLATION`.
  required final pulumi.Input<String> jobType,

  /// Parameter-Efficient Fine-Tuning (PEFT) method. Valid values: `LORA`.
  final pulumi.Input<String?>? peft,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptEula': ?acceptEula,
      'baseModelArn': baseModelArn,
      'customizationTechnique': ?customizationTechnique,
      'evaluationType': ?evaluationType,
      'evaluatorArn': ?evaluatorArn,
      'jobType': jobType,
      'peft': ?peft,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptEula: pulumi.decodeOptionalInput(
        map['acceptEula'],
        pulumi.decodeBool,
      ),
      baseModelArn: pulumi.decodeInput(
        map['baseModelArn'],
        pulumi.decodeString,
      ),
      customizationTechnique: pulumi.decodeOptionalInput(
        map['customizationTechnique'],
        pulumi.decodeString,
      ),
      evaluationType: pulumi.decodeOptionalInput(
        map['evaluationType'],
        pulumi.decodeString,
      ),
      evaluatorArn: pulumi.decodeOptionalInput(
        map['evaluatorArn'],
        pulumi.decodeString,
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      peft: pulumi.decodeOptionalInput(map['peft'], pulumi.decodeString),
    );
  }
}
