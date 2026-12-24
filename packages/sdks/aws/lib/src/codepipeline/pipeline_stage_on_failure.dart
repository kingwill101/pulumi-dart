// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_stage_on_failure_condition.dart';
import 'pipeline_stage_on_failure_retry_configuration.dart';

class const PipelineStageOnFailure({
  /// The conditions that are failure conditions. Defined as a `condition` block below.
  final pulumi.Input<PipelineStageOnFailureCondition?>? condition,

  /// The conditions that are configured as failure conditions. Possible values are `ROLLBACK`,  `FAIL`, `RETRY` and `SKIP`.
  final pulumi.Input<String?>? result,

  /// The retry configuration specifies automatic retry for a failed stage, along with the configured retry mode. Defined as a `retryConfiguration` block below.
  final pulumi.Input<PipelineStageOnFailureRetryConfiguration?>?
  retryConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStageOnFailureCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'result': ?result,
      'retryConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineStageOnFailureRetryConfiguration,
            Map<String, dynamic>
          >(retryConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        PipelineStageOnFailureCondition.fromMap,
      ),
      result: pulumi.decodeOptionalInput(map['result'], pulumi.decodeString),
      retryConfiguration: pulumi.decodeOptionalObjectInput(
        map['retryConfiguration'],
        PipelineStageOnFailureRetryConfiguration.fromMap,
      ),
    );
  }
}
