// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_image_quality_scores_detected_defect.dart';

/// Image quality scores for the page image.
class const GoogleCloudDocumentaiV1DocumentPageImageQualityScores({
  /// A list of detected defects.
  final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageImageQualityScoresDetectedDefect>?
  >?
  detectedDefects,

  /// The overall quality score. Range `[0, 1]` where `1` is perfect quality.
  final pulumi.Input<double?>? qualityScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectedDefects':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoogleCloudDocumentaiV1DocumentPageImageQualityScoresDetectedDefect
            >,
            List<Map<String, dynamic>>
          >(
            detectedDefects,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageImageQualityScoresDetectedDefect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'qualityScore': ?qualityScore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectedDefects: pulumi.decodeOptionalInput(
        map['detectedDefects'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageImageQualityScoresDetectedDefect
              .fromMap,
        ),
      ),
      qualityScore: pulumi.decodeOptionalInput(
        map['qualityScore'],
        pulumi.decodeNumber,
      ),
    );
  }
}
