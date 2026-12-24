// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_definition_human_loop_activation_config.dart';
import 'flow_definition_human_loop_config.dart';
import 'flow_definition_human_loop_request_source.dart';
import 'flow_definition_output_config.dart';

/// Input properties used for looking up and filtering FlowDefinition resources.
class const FlowDefinitionState({
  /// ARN assigned by AWS to this Flow Definition.
  final pulumi.Input<String?>? arn,

  /// The name of your flow definition.
  final pulumi.Input<String?>? flowDefinitionName,

  /// An object containing information about the events that trigger a human workflow. See Human Loop Activation Config details below.
  final pulumi.Input<FlowDefinitionHumanLoopActivationConfig?>?
  humanLoopActivationConfig,

  /// An object containing information about the tasks the human reviewers will perform. See Human Loop Config details below.
  final pulumi.Input<FlowDefinitionHumanLoopConfig?>? humanLoopConfig,

  /// Container for configuring the source of human task requests. Use to specify if Amazon Rekognition or Amazon Textract is used as an integration source. See Human Loop Request Source details below.
  final pulumi.Input<FlowDefinitionHumanLoopRequestSource?>?
  humanLoopRequestSource,

  /// An object containing information about where the human review results will be uploaded. See Output Config details below.
  final pulumi.Input<FlowDefinitionOutputConfig?>? outputConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the role needed to call other services on your behalf.
  final pulumi.Input<String?>? roleArn,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'flowDefinitionName': ?flowDefinitionName,
      'humanLoopActivationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDefinitionHumanLoopActivationConfig,
            Map<String, dynamic>
          >(humanLoopActivationConfig, (value) => value.toMap()),
      'humanLoopConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDefinitionHumanLoopConfig,
            Map<String, dynamic>
          >(humanLoopConfig, (value) => value.toMap()),
      'humanLoopRequestSource':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDefinitionHumanLoopRequestSource,
            Map<String, dynamic>
          >(humanLoopRequestSource, (value) => value.toMap()),
      'outputConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDefinitionOutputConfig,
            Map<String, dynamic>
          >(outputConfig, (value) => value.toMap()),
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      flowDefinitionName: pulumi.decodeOptionalInput(
        map['flowDefinitionName'],
        pulumi.decodeString,
      ),
      humanLoopActivationConfig: pulumi.decodeOptionalObjectInput(
        map['humanLoopActivationConfig'],
        FlowDefinitionHumanLoopActivationConfig.fromMap,
      ),
      humanLoopConfig: pulumi.decodeOptionalObjectInput(
        map['humanLoopConfig'],
        FlowDefinitionHumanLoopConfig.fromMap,
      ),
      humanLoopRequestSource: pulumi.decodeOptionalObjectInput(
        map['humanLoopRequestSource'],
        FlowDefinitionHumanLoopRequestSource.fromMap,
      ),
      outputConfig: pulumi.decodeOptionalObjectInput(
        map['outputConfig'],
        FlowDefinitionOutputConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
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
