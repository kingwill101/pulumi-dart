// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_override_configuration_audio_language_configuration.dart';
import 'project_override_configuration_audio_modality_processing.dart';
import 'project_override_configuration_audio_sensitive_data_configuration.dart';

class const ProjectOverrideConfigurationAudio({
  /// Language settings. See `languageConfiguration` Block below.
  final pulumi.Input<ProjectOverrideConfigurationAudioLanguageConfiguration?>?
  languageConfiguration,

  /// Whether to process video files. See `modalityProcessing` Block below.
  final pulumi.Input<ProjectOverrideConfigurationAudioModalityProcessing?>?
  modalityProcessing,

  /// Sensitive data detection settings. See `sensitiveDataConfiguration` Block below.
  final pulumi.Input<
    ProjectOverrideConfigurationAudioSensitiveDataConfiguration?
  >?
  sensitiveDataConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'languageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationAudioLanguageConfiguration,
            Map<String, dynamic>
          >(languageConfiguration, (value) => value.toMap()),
      'modalityProcessing':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationAudioModalityProcessing,
            Map<String, dynamic>
          >(modalityProcessing, (value) => value.toMap()),
      'sensitiveDataConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationAudioSensitiveDataConfiguration,
            Map<String, dynamic>
          >(sensitiveDataConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageConfiguration: pulumi.decodeOptionalObjectInput(
        map['languageConfiguration'],
        ProjectOverrideConfigurationAudioLanguageConfiguration.fromMap,
      ),
      modalityProcessing: pulumi.decodeOptionalObjectInput(
        map['modalityProcessing'],
        ProjectOverrideConfigurationAudioModalityProcessing.fromMap,
      ),
      sensitiveDataConfiguration: pulumi.decodeOptionalObjectInput(
        map['sensitiveDataConfiguration'],
        ProjectOverrideConfigurationAudioSensitiveDataConfiguration.fromMap,
      ),
    );
  }
}
