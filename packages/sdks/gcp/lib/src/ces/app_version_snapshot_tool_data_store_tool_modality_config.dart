// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_tool_data_store_tool_modality_config_grounding_config.dart';
import 'app_version_snapshot_tool_data_store_tool_modality_config_rewriter_config.dart';
import 'app_version_snapshot_tool_data_store_tool_modality_config_summarization_config.dart';

class const AppVersionSnapshotToolDataStoreToolModalityConfig({
  /// (Output)
  /// Grounding configuration.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotToolDataStoreToolModalityConfigGroundingConfig>?
  >?
  groundingConfigs,

  /// (Output)
  /// The modality type.
  /// Possible values:
  /// TEXT
  /// AUDIO
  final pulumi.Input<String?>? modalityType,

  /// (Output)
  /// Rewriter configuration.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotToolDataStoreToolModalityConfigRewriterConfig>?
  >?
  rewriterConfigs,

  /// (Output)
  /// Summarization configuration.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotToolDataStoreToolModalityConfigSummarizationConfig>?
  >?
  summarizationConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groundingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotToolDataStoreToolModalityConfigGroundingConfig
            >,
            List<Map<String, dynamic>>
          >(
            groundingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolDataStoreToolModalityConfigGroundingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modalityType': ?modalityType,
      'rewriterConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotToolDataStoreToolModalityConfigRewriterConfig
            >,
            List<Map<String, dynamic>>
          >(
            rewriterConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolDataStoreToolModalityConfigRewriterConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'summarizationConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotToolDataStoreToolModalityConfigSummarizationConfig
            >,
            List<Map<String, dynamic>>
          >(
            summarizationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolDataStoreToolModalityConfigSummarizationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groundingConfigs: pulumi.decodeOptionalInput(
        map['groundingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolDataStoreToolModalityConfigGroundingConfig
              .fromMap,
        ),
      ),
      modalityType: pulumi.decodeOptionalInput(
        map['modalityType'],
        pulumi.decodeString,
      ),
      rewriterConfigs: pulumi.decodeOptionalInput(
        map['rewriterConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolDataStoreToolModalityConfigRewriterConfig
              .fromMap,
        ),
      ),
      summarizationConfigs: pulumi.decodeOptionalInput(
        map['summarizationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolDataStoreToolModalityConfigSummarizationConfig
              .fromMap,
        ),
      ),
    );
  }
}
