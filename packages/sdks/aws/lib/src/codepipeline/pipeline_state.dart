// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_artifact_store.dart';
import 'pipeline_stage.dart';
import 'pipeline_trigger.dart';
import 'pipeline_trigger_all.dart';
import 'pipeline_variable.dart';

/// Input properties used for looking up and filtering Pipeline resources.
class const PipelineState({
  /// CodePipeline ARN.
  final pulumi.Input<String?>? arn,

  /// One or more artifactStore blocks. Artifact stores are documented below.
  final pulumi.Input<List<PipelineArtifactStore>?>? artifactStores,

  /// The method that the pipeline will use to handle multiple executions. The default mode is `SUPERSEDED`. For value values, refer to the [AWS documentation](https://docs.aws.amazon.com/codepipeline/latest/APIReference/API_PipelineDeclaration.html#CodePipeline-Type-PipelineDeclaration-executionMode).
  final pulumi.Input<String?>? executionMode,

  /// The name of the pipeline.
  final pulumi.Input<String?>? name,

  /// Type of the pipeline. Possible values are: `V1` and `V2`. Default value is `V1`.
  final pulumi.Input<String?>? pipelineType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Service role ARN that grants AWS CodePipeline permission to make calls to AWS services on your behalf.
  final pulumi.Input<String?>? roleArn,

  /// A stage block. Stages are documented below.
  final pulumi.Input<List<PipelineStage>?>? stages,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// A list of all triggers present on the pipeline, including default triggers added by AWS for `V2` pipelines which omit an explicit `trigger` definition.
  final pulumi.Input<List<PipelineTriggerAll>?>? triggerAlls,

  /// A trigger block. Valid only when `pipelineType` is `V2`. Triggers are documented below.
  final pulumi.Input<List<PipelineTrigger>?>? triggers,

  /// A pipeline-level variable block. Valid only when `pipelineType` is `V2`. Variable are documented below.
  ///
  /// **Note:** `QUEUED` or `PARALLEL` mode can only be used with V2 pipelines.
  final pulumi.Input<List<PipelineVariable>?>? variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'artifactStores':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineArtifactStore>,
            List<Map<String, dynamic>>
          >(
            artifactStores,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineArtifactStore,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionMode': ?executionMode,
      'name': ?name,
      'pipelineType': ?pipelineType,
      'region': ?region,
      'roleArn': ?roleArn,
      'stages':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineStage>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<PipelineStage, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'triggerAlls':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineTriggerAll>,
            List<Map<String, dynamic>>
          >(
            triggerAlls,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineTriggerAll,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggers':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineTrigger>,
            List<Map<String, dynamic>>
          >(
            triggers,
            (value) =>
                pulumi.Input.encodeList<PipelineTrigger, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'variables':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineVariable>,
            List<Map<String, dynamic>>
          >(
            variables,
            (value) =>
                pulumi.Input.encodeList<PipelineVariable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      artifactStores: pulumi.decodeOptionalInput(
        map['artifactStores'],
        (value) =>
            pulumi.decodeObjectList(value, PipelineArtifactStore.fromMap),
      ),
      executionMode: pulumi.decodeOptionalInput(
        map['executionMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pipelineType: pulumi.decodeOptionalInput(
        map['pipelineType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(value, PipelineStage.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      triggerAlls: pulumi.decodeOptionalInput(
        map['triggerAlls'],
        (value) => pulumi.decodeObjectList(value, PipelineTriggerAll.fromMap),
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeObjectList(value, PipelineTrigger.fromMap),
      ),
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeObjectList(value, PipelineVariable.fromMap),
      ),
    );
  }
}
