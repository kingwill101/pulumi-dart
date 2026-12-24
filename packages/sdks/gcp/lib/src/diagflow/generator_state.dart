// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generator_agent_coaching_context.dart';
import 'generator_free_form_context.dart';
import 'generator_inference_parameter.dart';
import 'generator_summarization_context.dart';

/// Input properties used for looking up and filtering Generator resources.
class const GeneratorState({
  /// Input of prebuilt Agent Coaching feature.
  /// Structure is documented below.
  final pulumi.Input<GeneratorAgentCoachingContext?>? agentCoachingContext,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. Human readable description of the generator.
  final pulumi.Input<String?>? description,

  /// Input of free form generator to LLM.
  /// Structure is documented below.
  final pulumi.Input<GeneratorFreeFormContext?>? freeFormContext,

  /// Optional. The ID to use for the generator, which will become the final component of the generator's resource name.
  final pulumi.Input<String?>? generatorId,

  /// Optional. Inference parameters for this generator.
  /// Structure is documented below.
  final pulumi.Input<GeneratorInferenceParameter?>? inferenceParameter,

  /// desc
  final pulumi.Input<String?>? location,

  /// The resource name of the generator.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Optional. The published Large Language Model name. * To use the latest model version, specify the model name without version number. Example: text-bison * To use a stable model version, specify the version number as well. Example: text-bison@002.
  final pulumi.Input<String?>? publishedModel,

  /// Input of prebuilt Summarization feature.
  /// Structure is documented below.
  final pulumi.Input<GeneratorSummarizationContext?>? summarizationContext,

  /// Optional. Resource names of the tools that the generator can choose from. Format: `projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/tools/&lt;tool ID&gt;`.
  final pulumi.Input<List<String>?>? tools,

  /// Optional. The trigger event of the generator. It defines when the generator is triggered in a conversation.
  /// Possible values are: `END_OF_UTTERANCE`, `MANUAL_CALL`, `CUSTOMER_MESSAGE`, `AGENT_MESSAGE`.
  final pulumi.Input<String?>? triggerEvent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentCoachingContext':
          ?pulumi.Input.mapOptionalInputValue<
            GeneratorAgentCoachingContext,
            Map<String, dynamic>
          >(agentCoachingContext, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'freeFormContext':
          ?pulumi.Input.mapOptionalInputValue<
            GeneratorFreeFormContext,
            Map<String, dynamic>
          >(freeFormContext, (value) => value.toMap()),
      'generatorId': ?generatorId,
      'inferenceParameter':
          ?pulumi.Input.mapOptionalInputValue<
            GeneratorInferenceParameter,
            Map<String, dynamic>
          >(inferenceParameter, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'publishedModel': ?publishedModel,
      'summarizationContext':
          ?pulumi.Input.mapOptionalInputValue<
            GeneratorSummarizationContext,
            Map<String, dynamic>
          >(summarizationContext, (value) => value.toMap()),
      'tools': ?tools,
      'triggerEvent': ?triggerEvent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentCoachingContext: pulumi.decodeOptionalObjectInput(
        map['agentCoachingContext'],
        GeneratorAgentCoachingContext.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      freeFormContext: pulumi.decodeOptionalObjectInput(
        map['freeFormContext'],
        GeneratorFreeFormContext.fromMap,
      ),
      generatorId: pulumi.decodeOptionalInput(
        map['generatorId'],
        pulumi.decodeString,
      ),
      inferenceParameter: pulumi.decodeOptionalObjectInput(
        map['inferenceParameter'],
        GeneratorInferenceParameter.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publishedModel: pulumi.decodeOptionalInput(
        map['publishedModel'],
        pulumi.decodeString,
      ),
      summarizationContext: pulumi.decodeOptionalObjectInput(
        map['summarizationContext'],
        GeneratorSummarizationContext.fromMap,
      ),
      tools: pulumi.decodeOptionalInput(
        map['tools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      triggerEvent: pulumi.decodeOptionalInput(
        map['triggerEvent'],
        pulumi.decodeString,
      ),
    );
  }
}
