// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_data_store_tool_modality_config_grounding_config.dart';
import 'tool_data_store_tool_modality_config_rewriter_config.dart';
import 'tool_data_store_tool_modality_config_snippets_config.dart';
import 'tool_data_store_tool_modality_config_summarization_config.dart';

class const ToolDataStoreToolModalityConfig({
  /// Grounding configuration.
  /// Structure is documented below.
  final pulumi.Input<ToolDataStoreToolModalityConfigGroundingConfig?>?
  groundingConfig,

  /// The modality type.
  /// Possible values:
  /// TEXT
  /// AUDIO
  required final pulumi.Input<String> modalityType,

  /// Rewriter configuration.
  /// Structure is documented below.
  final pulumi.Input<ToolDataStoreToolModalityConfigRewriterConfig?>?
  rewriterConfig,

  /// Snippets configuration.
  /// Structure is documented below.
  final pulumi.Input<ToolDataStoreToolModalityConfigSnippetsConfig?>?
  snippetsConfig,

  /// Summarization configuration.
  /// Structure is documented below.
  final pulumi.Input<ToolDataStoreToolModalityConfigSummarizationConfig?>?
  summarizationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groundingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolDataStoreToolModalityConfigGroundingConfig,
            Map<String, dynamic>
          >(groundingConfig, (value) => value.toMap()),
      'modalityType': modalityType,
      'rewriterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolDataStoreToolModalityConfigRewriterConfig,
            Map<String, dynamic>
          >(rewriterConfig, (value) => value.toMap()),
      'snippetsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolDataStoreToolModalityConfigSnippetsConfig,
            Map<String, dynamic>
          >(snippetsConfig, (value) => value.toMap()),
      'summarizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolDataStoreToolModalityConfigSummarizationConfig,
            Map<String, dynamic>
          >(summarizationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groundingConfig: pulumi.decodeOptionalObjectInput(
        map['groundingConfig'],
        ToolDataStoreToolModalityConfigGroundingConfig.fromMap,
      ),
      modalityType: pulumi.decodeInput(
        map['modalityType'],
        pulumi.decodeString,
      ),
      rewriterConfig: pulumi.decodeOptionalObjectInput(
        map['rewriterConfig'],
        ToolDataStoreToolModalityConfigRewriterConfig.fromMap,
      ),
      snippetsConfig: pulumi.decodeOptionalObjectInput(
        map['snippetsConfig'],
        ToolDataStoreToolModalityConfigSnippetsConfig.fromMap,
      ),
      summarizationConfig: pulumi.decodeOptionalObjectInput(
        map['summarizationConfig'],
        ToolDataStoreToolModalityConfigSummarizationConfig.fromMap,
      ),
    );
  }
}
