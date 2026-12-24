// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_image_extraction_bounding_box.dart';
import 'project_standard_output_configuration_image_extraction_category.dart';

class const ProjectStandardOutputConfigurationImageExtraction({
  /// Whether to include bounding boxes. See `boundingBox` Block below.
  required final pulumi.Input<
    ProjectStandardOutputConfigurationImageExtractionBoundingBox
  >
  boundingBox,

  /// Categories to extract. See `video.category` Block below.
  required final pulumi.Input<
    ProjectStandardOutputConfigurationImageExtractionCategory
  >
  category,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boundingBox':
          pulumi.Input.mapInputValue<
            ProjectStandardOutputConfigurationImageExtractionBoundingBox,
            Map<String, dynamic>
          >(boundingBox, (value) => value.toMap()),
      'category':
          pulumi.Input.mapInputValue<
            ProjectStandardOutputConfigurationImageExtractionCategory,
            Map<String, dynamic>
          >(category, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boundingBox: pulumi.decodeObjectInput(
        map['boundingBox'],
        ProjectStandardOutputConfigurationImageExtractionBoundingBox.fromMap,
      ),
      category: pulumi.decodeObjectInput(
        map['category'],
        ProjectStandardOutputConfigurationImageExtractionCategory.fromMap,
      ),
    );
  }
}
