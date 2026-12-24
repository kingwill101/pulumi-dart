// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_document_extraction_bounding_box.dart';
import 'project_standard_output_configuration_document_extraction_granularity.dart';

class const ProjectStandardOutputConfigurationDocumentExtraction({
  /// Whether to include bounding boxes. See `boundingBox` Block below.
  required final pulumi.Input<
    ProjectStandardOutputConfigurationDocumentExtractionBoundingBox
  >
  boundingBox,

  /// Extraction granularity. See `granularity` Block below.
  required final pulumi.Input<
    ProjectStandardOutputConfigurationDocumentExtractionGranularity
  >
  granularity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boundingBox':
          pulumi.Input.mapInputValue<
            ProjectStandardOutputConfigurationDocumentExtractionBoundingBox,
            Map<String, dynamic>
          >(boundingBox, (value) => value.toMap()),
      'granularity':
          pulumi.Input.mapInputValue<
            ProjectStandardOutputConfigurationDocumentExtractionGranularity,
            Map<String, dynamic>
          >(granularity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boundingBox: pulumi.decodeObjectInput(
        map['boundingBox'],
        ProjectStandardOutputConfigurationDocumentExtractionBoundingBox.fromMap,
      ),
      granularity: pulumi.decodeObjectInput(
        map['granularity'],
        ProjectStandardOutputConfigurationDocumentExtractionGranularity.fromMap,
      ),
    );
  }
}
