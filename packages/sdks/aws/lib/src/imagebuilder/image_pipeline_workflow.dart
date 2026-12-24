// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_pipeline_workflow_parameter.dart';

class const ImagePipelineWorkflow({
  /// The action to take if the workflow fails. Must be one of `CONTINUE` or `ABORT`.
  final pulumi.Input<String?>? onFailure,

  /// The parallel group in which to run a test Workflow.
  final pulumi.Input<String?>? parallelGroup,

  /// Configuration block for the workflow parameters. Detailed below.
  final pulumi.Input<List<ImagePipelineWorkflowParameter>?>? parameters,

  /// ARN of the Image Builder Workflow.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> workflowArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onFailure': ?onFailure,
      'parallelGroup': ?parallelGroup,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImagePipelineWorkflowParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ImagePipelineWorkflowParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workflowArn': workflowArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onFailure: pulumi.decodeOptionalInput(
        map['onFailure'],
        pulumi.decodeString,
      ),
      parallelGroup: pulumi.decodeOptionalInput(
        map['parallelGroup'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ImagePipelineWorkflowParameter.fromMap,
        ),
      ),
      workflowArn: pulumi.decodeInput(map['workflowArn'], pulumi.decodeString),
    );
  }
}
