// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_on_exception_step.dart';
import 'workflow_step.dart';

/// Input properties used for looking up and filtering Workflow resources.
class const WorkflowState({
  /// Workflow ARN.
  final pulumi.Input<String?>? arn,

  /// Textual description for the workflow.
  final pulumi.Input<String?>? description,

  /// Steps (actions) to take if errors are encountered during execution of the workflow. See `onExceptionSteps` Block below.
  final pulumi.Input<List<WorkflowOnExceptionStep>?>? onExceptionSteps,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Details for the steps that are in the specified workflow. See `steps` Block below.
  final pulumi.Input<List<WorkflowStep>?>? steps,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'onExceptionSteps':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkflowOnExceptionStep>,
            List<Map<String, dynamic>>
          >(
            onExceptionSteps,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowOnExceptionStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'steps':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkflowStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<WorkflowStep, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      onExceptionSteps: pulumi.decodeOptionalInput(
        map['onExceptionSteps'],
        (value) =>
            pulumi.decodeObjectList(value, WorkflowOnExceptionStep.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      steps: pulumi.decodeOptionalInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, WorkflowStep.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
