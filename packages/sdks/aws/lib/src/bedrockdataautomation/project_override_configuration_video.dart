// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_override_configuration_video_modality_processing.dart';
import 'project_override_configuration_video_sensitive_data_configuration.dart';

class const ProjectOverrideConfigurationVideo({
  /// Whether to process video files. See `modalityProcessing` Block below.
  final pulumi.Input<ProjectOverrideConfigurationVideoModalityProcessing?>?
  modalityProcessing,

  /// Sensitive data detection settings. See `sensitiveDataConfiguration` Block below.
  final pulumi.Input<
    ProjectOverrideConfigurationVideoSensitiveDataConfiguration?
  >?
  sensitiveDataConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modalityProcessing':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationVideoModalityProcessing,
            Map<String, dynamic>
          >(modalityProcessing, (value) => value.toMap()),
      'sensitiveDataConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationVideoSensitiveDataConfiguration,
            Map<String, dynamic>
          >(sensitiveDataConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modalityProcessing: pulumi.decodeOptionalObjectInput(
        map['modalityProcessing'],
        ProjectOverrideConfigurationVideoModalityProcessing.fromMap,
      ),
      sensitiveDataConfiguration: pulumi.decodeOptionalObjectInput(
        map['sensitiveDataConfiguration'],
        ProjectOverrideConfigurationVideoSensitiveDataConfiguration.fromMap,
      ),
    );
  }
}
