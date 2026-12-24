// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generator_agent_coaching_context_instruction.dart';

class const GeneratorAgentCoachingContext({
  /// Optional. Customized instructions for agent coaching.
  /// Structure is documented below.
  final pulumi.Input<List<GeneratorAgentCoachingContextInstruction>?>?
  instructions,

  /// Optional. Output language code.
  final pulumi.Input<String?>? outputLanguageCode,

  /// Optional. The overarching guidance for the agent coaching. This should be set only for v1.5 and later versions.
  final pulumi.Input<String?>? overarchingGuidance,

  /// Optional. Version of the feature. If not set, default to latest version. Current candidates are ["2.5"].
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instructions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GeneratorAgentCoachingContextInstruction>,
            List<Map<String, dynamic>>
          >(
            instructions,
            (value) =>
                pulumi.Input.encodeList<
                  GeneratorAgentCoachingContextInstruction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outputLanguageCode': ?outputLanguageCode,
      'overarchingGuidance': ?overarchingGuidance,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instructions: pulumi.decodeOptionalInput(
        map['instructions'],
        (value) => pulumi.decodeObjectList(
          value,
          GeneratorAgentCoachingContextInstruction.fromMap,
        ),
      ),
      outputLanguageCode: pulumi.decodeOptionalInput(
        map['outputLanguageCode'],
        pulumi.decodeString,
      ),
      overarchingGuidance: pulumi.decodeOptionalInput(
        map['overarchingGuidance'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
