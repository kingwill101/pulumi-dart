// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_spec_source_code_spec_agent_config_source.dart';
import 'ai_reasoning_engine_spec_source_code_spec_developer_connect_source.dart';
import 'ai_reasoning_engine_spec_source_code_spec_image_spec.dart';
import 'ai_reasoning_engine_spec_source_code_spec_inline_source.dart';
import 'ai_reasoning_engine_spec_source_code_spec_python_spec.dart';

class const AiReasoningEngineSpecSourceCodeSpec({
  /// Optional. Specification for the deploying from agent config.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineSpecSourceCodeSpecAgentConfigSource?>?
  agentConfigSource,

  /// Specification for source code to be fetched from a Git repository managed through the Developer Connect service.
  /// Structure is documented below.
  final pulumi.Input<
    AiReasoningEngineSpecSourceCodeSpecDeveloperConnectSource?
  >?
  developerConnectSource,

  /// Configuration for building an image with custom config file.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineSpecSourceCodeSpecImageSpec?>? imageSpec,

  /// Source code is provided directly in the request.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineSpecSourceCodeSpecInlineSource?>?
  inlineSource,

  /// Specification for running a Python application from source.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineSpecSourceCodeSpecPythonSpec?>?
  pythonSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentConfigSource':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecSourceCodeSpecAgentConfigSource,
            Map<String, dynamic>
          >(agentConfigSource, (value) => value.toMap()),
      'developerConnectSource':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecSourceCodeSpecDeveloperConnectSource,
            Map<String, dynamic>
          >(developerConnectSource, (value) => value.toMap()),
      'imageSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecSourceCodeSpecImageSpec,
            Map<String, dynamic>
          >(imageSpec, (value) => value.toMap()),
      'inlineSource':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecSourceCodeSpecInlineSource,
            Map<String, dynamic>
          >(inlineSource, (value) => value.toMap()),
      'pythonSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpecSourceCodeSpecPythonSpec,
            Map<String, dynamic>
          >(pythonSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentConfigSource: pulumi.decodeOptionalObjectInput(
        map['agentConfigSource'],
        AiReasoningEngineSpecSourceCodeSpecAgentConfigSource.fromMap,
      ),
      developerConnectSource: pulumi.decodeOptionalObjectInput(
        map['developerConnectSource'],
        AiReasoningEngineSpecSourceCodeSpecDeveloperConnectSource.fromMap,
      ),
      imageSpec: pulumi.decodeOptionalObjectInput(
        map['imageSpec'],
        AiReasoningEngineSpecSourceCodeSpecImageSpec.fromMap,
      ),
      inlineSource: pulumi.decodeOptionalObjectInput(
        map['inlineSource'],
        AiReasoningEngineSpecSourceCodeSpecInlineSource.fromMap,
      ),
      pythonSpec: pulumi.decodeOptionalObjectInput(
        map['pythonSpec'],
        AiReasoningEngineSpecSourceCodeSpecPythonSpec.fromMap,
      ),
    );
  }
}
