// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_online_evaluator_config_random_sampling.dart';

class const AiOnlineEvaluatorConfig({
  /// The maximum number of evaluations to perform per run. If set to 0, the
  /// number is unbounded.
  final pulumi.Input<String?>? maxEvaluatedSamplesPerRun,

  /// Configuration for random sampling. This is the sampling method used to
  /// select traces for evaluation.
  /// Structure is documented below.
  final pulumi.Input<AiOnlineEvaluatorConfigRandomSampling?>? randomSampling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxEvaluatedSamplesPerRun': ?maxEvaluatedSamplesPerRun,
      'randomSampling':
          ?pulumi.Input.mapOptionalInputValue<
            AiOnlineEvaluatorConfigRandomSampling,
            Map<String, dynamic>
          >(randomSampling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxEvaluatedSamplesPerRun: pulumi.decodeOptionalInput(
        map['maxEvaluatedSamplesPerRun'],
        pulumi.decodeString,
      ),
      randomSampling: pulumi.decodeOptionalObjectInput(
        map['randomSampling'],
        AiOnlineEvaluatorConfigRandomSampling.fromMap,
      ),
    );
  }
}
