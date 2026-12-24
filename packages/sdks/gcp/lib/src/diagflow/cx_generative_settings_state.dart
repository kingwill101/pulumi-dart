// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_generative_settings_fallback_settings.dart';
import 'cx_generative_settings_generative_safety_settings.dart';
import 'cx_generative_settings_knowledge_connector_settings.dart';
import 'cx_generative_settings_llm_model_settings.dart';

/// Input properties used for looking up and filtering CxGenerativeSettings resources.
class const CxGenerativeSettingsState({
  /// Settings for Generative Fallback.
  /// Structure is documented below.
  final pulumi.Input<CxGenerativeSettingsFallbackSettings?>? fallbackSettings,

  /// Settings for Generative Safety.
  /// Structure is documented below.
  final pulumi.Input<CxGenerativeSettingsGenerativeSafetySettings?>?
  generativeSafetySettings,

  /// Settings for knowledge connector.
  /// Structure is documented below.
  final pulumi.Input<CxGenerativeSettingsKnowledgeConnectorSettings?>?
  knowledgeConnectorSettings,

  /// Language for this settings.
  final pulumi.Input<String?>? languageCode,

  /// LLM model settings.
  /// Structure is documented below.
  final pulumi.Input<CxGenerativeSettingsLlmModelSettings?>? llmModelSettings,

  /// The unique identifier of the generativeSettings.
  /// Format: projects/&lt;ProjectID&gt;/locations/&lt;LocationID&gt;/agents/&lt;AgentID&gt;/generativeSettings.
  final pulumi.Input<String?>? name,

  /// The agent to create a flow for.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;.
  final pulumi.Input<String?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fallbackSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CxGenerativeSettingsFallbackSettings,
            Map<String, dynamic>
          >(fallbackSettings, (value) => value.toMap()),
      'generativeSafetySettings':
          ?pulumi.Input.mapOptionalInputValue<
            CxGenerativeSettingsGenerativeSafetySettings,
            Map<String, dynamic>
          >(generativeSafetySettings, (value) => value.toMap()),
      'knowledgeConnectorSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CxGenerativeSettingsKnowledgeConnectorSettings,
            Map<String, dynamic>
          >(knowledgeConnectorSettings, (value) => value.toMap()),
      'languageCode': ?languageCode,
      'llmModelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CxGenerativeSettingsLlmModelSettings,
            Map<String, dynamic>
          >(llmModelSettings, (value) => value.toMap()),
      'name': ?name,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fallbackSettings: pulumi.decodeOptionalObjectInput(
        map['fallbackSettings'],
        CxGenerativeSettingsFallbackSettings.fromMap,
      ),
      generativeSafetySettings: pulumi.decodeOptionalObjectInput(
        map['generativeSafetySettings'],
        CxGenerativeSettingsGenerativeSafetySettings.fromMap,
      ),
      knowledgeConnectorSettings: pulumi.decodeOptionalObjectInput(
        map['knowledgeConnectorSettings'],
        CxGenerativeSettingsKnowledgeConnectorSettings.fromMap,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      llmModelSettings: pulumi.decodeOptionalObjectInput(
        map['llmModelSettings'],
        CxGenerativeSettingsLlmModelSettings.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
    );
  }
}
