// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_audio_extraction_category_type_configuration.dart';

class const ProjectStandardOutputConfigurationAudioExtractionCategory({
  required final pulumi.Input<String> state,

  /// Per-category type settings. See `typeConfiguration` Block below.
  final pulumi.Input<
    ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfiguration?
  >?
  typeConfiguration,
  final pulumi.Input<List<String>?>? types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state': state,
      'typeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfiguration,
            Map<String, dynamic>
          >(typeConfiguration, (value) => value.toMap()),
      'types': ?types,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      typeConfiguration: pulumi.decodeOptionalObjectInput(
        map['typeConfiguration'],
        ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfiguration
            .fromMap,
      ),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
