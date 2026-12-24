// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_tool_data_store_tool_modality_config_summarization_config_model_setting.dart';

class const AppVersionSnapshotToolDataStoreToolModalityConfigSummarizationConfig({
  /// (Output)
  /// Whether summarization is disabled.
  final pulumi.Input<bool?>? disabled,

  /// (Output)
  /// Model settings contains various configurations for the LLM model.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AppVersionSnapshotToolDataStoreToolModalityConfigSummarizationConfigModelSetting
    >?
  >?
  modelSettings,

  /// (Output)
  /// The prompt definition. If not set, default prompt will be used.
  final pulumi.Input<String?>? prompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotToolDataStoreToolModalityConfigSummarizationConfigModelSetting
            >,
            List<Map<String, dynamic>>
          >(
            modelSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolDataStoreToolModalityConfigSummarizationConfigModelSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prompt': ?prompt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      modelSettings: pulumi.decodeOptionalInput(
        map['modelSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolDataStoreToolModalityConfigSummarizationConfigModelSetting
              .fromMap,
        ),
      ),
      prompt: pulumi.decodeOptionalInput(map['prompt'], pulumi.decodeString),
    );
  }
}
