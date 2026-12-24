// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_parallel_config_step_lambda_event_source_mapping_config_region_event_source_mapping.dart';
import 'plan_workflow_step_parallel_config_step_lambda_event_source_mapping_config_ungraceful.dart';

class const PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfig({
  /// Action to perform on the event source mapping.
  required final pulumi.Input<String> action,

  /// Event source mappings per region. See `regionEventSourceMapping` Block for details.
  final pulumi.Input<
    List<
      PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfigRegionEventSourceMapping
    >?
  >?
  regionEventSourceMappings,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,

  /// Ungraceful behavior configuration. See `workflow.step.lambda_event_source_mapping_config.ungraceful` Block for details.
  final pulumi.Input<
    List<
      PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfigUngraceful
    >?
  >?
  ungracefuls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'regionEventSourceMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfigRegionEventSourceMapping
            >,
            List<Map<String, dynamic>>
          >(
            regionEventSourceMappings,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfigRegionEventSourceMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeoutMinutes': ?timeoutMinutes,
      'ungracefuls':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfigUngraceful
            >,
            List<Map<String, dynamic>>
          >(
            ungracefuls,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfigUngraceful,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      regionEventSourceMappings: pulumi.decodeOptionalInput(
        map['regionEventSourceMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfigRegionEventSourceMapping
              .fromMap,
        ),
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
      ungracefuls: pulumi.decodeOptionalInput(
        map['ungracefuls'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfigUngraceful
              .fromMap,
        ),
      ),
    );
  }
}
