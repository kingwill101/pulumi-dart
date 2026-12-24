// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_override_configuration_image_modality_processing.dart';
import 'project_override_configuration_image_sensitive_data_configuration.dart';

class const ProjectOverrideConfigurationImage({
  /// Whether to process video files. See `modalityProcessing` Block below.
  final pulumi.Input<ProjectOverrideConfigurationImageModalityProcessing?>?
  modalityProcessing,

  /// Sensitive data detection settings. See `sensitiveDataConfiguration` Block below.
  final pulumi.Input<
    ProjectOverrideConfigurationImageSensitiveDataConfiguration?
  >?
  sensitiveDataConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modalityProcessing':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationImageModalityProcessing,
            Map<String, dynamic>
          >(modalityProcessing, (value) => value.toMap()),
      'sensitiveDataConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationImageSensitiveDataConfiguration,
            Map<String, dynamic>
          >(sensitiveDataConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modalityProcessing: pulumi.decodeOptionalObjectInput(
        map['modalityProcessing'],
        ProjectOverrideConfigurationImageModalityProcessing.fromMap,
      ),
      sensitiveDataConfiguration: pulumi.decodeOptionalObjectInput(
        map['sensitiveDataConfiguration'],
        ProjectOverrideConfigurationImageSensitiveDataConfiguration.fromMap,
      ),
    );
  }
}
