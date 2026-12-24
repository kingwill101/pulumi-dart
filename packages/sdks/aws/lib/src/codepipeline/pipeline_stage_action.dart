// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_stage_action_output_artifacts_for_compute_action.dart';

class const PipelineStageAction({
  /// A category defines what kind of action can be taken in the stage, and constrains the provider type for the action. Possible values are `Approval`, `Build`, `Deploy`, `Invoke`, `Source`, `Compute` and `Test`.
  required final pulumi.Input<String> category,

  /// A list of shell commands to run with the compute action.
  final pulumi.Input<List<String>?>? commands,

  /// A map of the action declaration's configuration. Configurations options for action types and providers can be found in the [Pipeline Structure Reference](http://docs.aws.amazon.com/codepipeline/latest/userguide/reference-pipeline-structure.html#action-requirements) and [Action Structure Reference](https://docs.aws.amazon.com/codepipeline/latest/userguide/action-reference.html) documentation. Note: The `DetectChanges` parameter (optional, default value is true) in the `configuration` section causes CodePipeline to automatically start your pipeline upon new commits. Please refer to AWS Documentation for more details: https://docs.aws.amazon.com/codepipeline/latest/userguide/action-reference-CodestarConnectionSource.html#action-reference-CodestarConnectionSource-config.
  final pulumi.Input<Map<String, String>?>? configuration,

  /// A list of artifact names to be worked on.
  final pulumi.Input<List<String>?>? inputArtifacts,

  /// The action declaration's name.
  required final pulumi.Input<String> name,

  /// The namespace all output variables will be accessed from.
  final pulumi.Input<String?>? namespace,

  /// A list of artifact names to output. Output artifact names must be unique within a pipeline. If the action is `Compute`, this argument is ignored.
  final pulumi.Input<List<String>?>? outputArtifacts,

  /// A block of output artifacts for the compute action. If the action is not `Compute`, this argument is ignored.
  final pulumi.Input<List<PipelineStageActionOutputArtifactsForComputeAction>?>?
  outputArtifactsForComputeActions,

  /// A list of variables that are to be exported from the compute action.
  final pulumi.Input<List<String>?>? outputVariables,

  /// The creator of the action being called. Possible values are `AWS`, `Custom` and `ThirdParty`.
  required final pulumi.Input<String> owner,

  /// The provider of the service being called by the action. Valid providers are determined by the action category. Provider names are listed in the [Action Structure Reference](https://docs.aws.amazon.com/codepipeline/latest/userguide/action-reference.html) documentation.
  required final pulumi.Input<String> provider,

  /// The region in which to run the action.
  final pulumi.Input<String?>? region,

  /// The ARN of the IAM service role that will perform the declared action. This is assumed through the roleArn for the pipeline.
  final pulumi.Input<String?>? roleArn,

  /// The order in which actions are run.
  final pulumi.Input<int?>? runOrder,

  /// The action timeout for the rule.
  final pulumi.Input<int?>? timeoutInMinutes,

  /// A string that identifies the action type.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'commands': ?commands,
      'configuration': ?configuration,
      'inputArtifacts': ?inputArtifacts,
      'name': name,
      'namespace': ?namespace,
      'outputArtifacts': ?outputArtifacts,
      'outputArtifactsForComputeActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineStageActionOutputArtifactsForComputeAction>,
            List<Map<String, dynamic>>
          >(
            outputArtifactsForComputeActions,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineStageActionOutputArtifactsForComputeAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outputVariables': ?outputVariables,
      'owner': owner,
      'provider': provider,
      'region': ?region,
      'roleArn': ?roleArn,
      'runOrder': ?runOrder,
      'timeoutInMinutes': ?timeoutInMinutes,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      configuration: pulumi.decodeOptionalInput(
        map['configuration'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      inputArtifacts: pulumi.decodeOptionalInput(
        map['inputArtifacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      outputArtifacts: pulumi.decodeOptionalInput(
        map['outputArtifacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outputArtifactsForComputeActions: pulumi.decodeOptionalInput(
        map['outputArtifactsForComputeActions'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineStageActionOutputArtifactsForComputeAction.fromMap,
        ),
      ),
      outputVariables: pulumi.decodeOptionalInput(
        map['outputVariables'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
      provider: pulumi.decodeInput(map['provider'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      runOrder: pulumi.decodeOptionalInput(map['runOrder'], pulumi.decodeInt),
      timeoutInMinutes: pulumi.decodeOptionalInput(
        map['timeoutInMinutes'],
        pulumi.decodeInt,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
