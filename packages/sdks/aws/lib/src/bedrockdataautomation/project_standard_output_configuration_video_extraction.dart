// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_video_extraction_bounding_box.dart';
import 'project_standard_output_configuration_video_extraction_category.dart';

class const ProjectStandardOutputConfigurationVideoExtraction({
  /// Whether to include bounding boxes. See `boundingBox` Block below.
  required final pulumi.Input<
    ProjectStandardOutputConfigurationVideoExtractionBoundingBox
  >
  boundingBox,

  /// Categories to extract. See `video.category` Block below.
  required final pulumi.Input<
    ProjectStandardOutputConfigurationVideoExtractionCategory
  >
  category,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boundingBox':
          pulumi.Input.mapInputValue<
            ProjectStandardOutputConfigurationVideoExtractionBoundingBox,
            Map<String, dynamic>
          >(boundingBox, (value) => value.toMap()),
      'category':
          pulumi.Input.mapInputValue<
            ProjectStandardOutputConfigurationVideoExtractionCategory,
            Map<String, dynamic>
          >(category, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boundingBox: pulumi.decodeObjectInput(
        map['boundingBox'],
        ProjectStandardOutputConfigurationVideoExtractionBoundingBox.fromMap,
      ),
      category: pulumi.decodeObjectInput(
        map['category'],
        ProjectStandardOutputConfigurationVideoExtractionCategory.fromMap,
      ),
    );
  }
}
