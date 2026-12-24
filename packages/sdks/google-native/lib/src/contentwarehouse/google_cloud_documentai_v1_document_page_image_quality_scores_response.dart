// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_image_quality_scores_detected_defect_response.dart';

/// Image quality scores for the page image.
class const GoogleCloudDocumentaiV1DocumentPageImageQualityScoresResponse({
  /// A list of detected defects.
  required final pulumi.Input<
    List<
      GoogleCloudDocumentaiV1DocumentPageImageQualityScoresDetectedDefectResponse
    >
  >
  detectedDefects,

  /// The overall quality score. Range `[0, 1]` where `1` is perfect quality.
  required final pulumi.Input<double> qualityScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectedDefects':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDocumentaiV1DocumentPageImageQualityScoresDetectedDefectResponse
            >,
            List<Map<String, dynamic>>
          >(
            detectedDefects,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageImageQualityScoresDetectedDefectResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'qualityScore': qualityScore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectedDefects: pulumi.decodeInput(
        map['detectedDefects'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageImageQualityScoresDetectedDefectResponse
              .fromMap,
        ),
      ),
      qualityScore: pulumi.decodeInput(
        map['qualityScore'],
        pulumi.decodeNumber,
      ),
    );
  }
}
