// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_audio_extraction_category.dart';

class const ProjectStandardOutputConfigurationAudioExtraction({
  /// Categories to extract. See `video.category` Block below.
  required final pulumi.Input<
    ProjectStandardOutputConfigurationAudioExtractionCategory
  >
  category,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category':
          pulumi.Input.mapInputValue<
            ProjectStandardOutputConfigurationAudioExtractionCategory,
            Map<String, dynamic>
          >(category, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeObjectInput(
        map['category'],
        ProjectStandardOutputConfigurationAudioExtractionCategory.fromMap,
      ),
    );
  }
}
