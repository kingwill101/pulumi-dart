// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobExperimentConfig({
  /// Name of the SageMaker AI Experiment to associate with.
  final pulumi.Input<String?>? experimentName,

  /// Name of the Experiment Run to associate with.
  final pulumi.Input<String?>? runName,

  /// Display name for the trial component.
  final pulumi.Input<String?>? trialComponentDisplayName,

  /// Name of the SageMaker AI Trial to associate with.
  final pulumi.Input<String?>? trialName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'experimentName': ?experimentName,
      'runName': ?runName,
      'trialComponentDisplayName': ?trialComponentDisplayName,
      'trialName': ?trialName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      experimentName: pulumi.decodeOptionalInput(
        map['experimentName'],
        pulumi.decodeString,
      ),
      runName: pulumi.decodeOptionalInput(map['runName'], pulumi.decodeString),
      trialComponentDisplayName: pulumi.decodeOptionalInput(
        map['trialComponentDisplayName'],
        pulumi.decodeString,
      ),
      trialName: pulumi.decodeOptionalInput(
        map['trialName'],
        pulumi.decodeString,
      ),
    );
  }
}
