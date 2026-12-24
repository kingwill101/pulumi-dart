// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_data_store_tool_modality_config_summarization_config_model_settings.dart';

class const ToolDataStoreToolModalityConfigSummarizationConfig({
  /// Whether summarization is disabled.
  final pulumi.Input<bool?>? disabled,

  /// Model settings contains various configurations for the LLM model.
  /// Structure is documented below.
  final pulumi.Input<
    ToolDataStoreToolModalityConfigSummarizationConfigModelSettings?
  >?
  modelSettings,

  /// The prompt definition. If not set, default prompt will be used.
  final pulumi.Input<String?>? prompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ToolDataStoreToolModalityConfigSummarizationConfigModelSettings,
            Map<String, dynamic>
          >(modelSettings, (value) => value.toMap()),
      'prompt': ?prompt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      modelSettings: pulumi.decodeOptionalObjectInput(
        map['modelSettings'],
        ToolDataStoreToolModalityConfigSummarizationConfigModelSettings.fromMap,
      ),
      prompt: pulumi.decodeOptionalInput(map['prompt'], pulumi.decodeString),
    );
  }
}
