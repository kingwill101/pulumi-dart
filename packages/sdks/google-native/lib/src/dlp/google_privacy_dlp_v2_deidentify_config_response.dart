// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_image_transformations_response.dart';
import 'google_privacy_dlp_v2_info_type_transformations_response.dart';
import 'google_privacy_dlp_v2_record_transformations_response.dart';
import 'google_privacy_dlp_v2_transformation_error_handling_response.dart';

/// The configuration that controls how the data will change.
class const GooglePrivacyDlpV2DeidentifyConfigResponse({
  /// Treat the dataset as an image and redact.
  required final pulumi.Input<GooglePrivacyDlpV2ImageTransformationsResponse>
  imageTransformations,

  /// Treat the dataset as free-form text and apply the same free text transformation everywhere.
  required final pulumi.Input<GooglePrivacyDlpV2InfoTypeTransformationsResponse>
  infoTypeTransformations,

  /// Treat the dataset as structured. Transformations can be applied to specific locations within structured datasets, such as transforming a column within a table.
  required final pulumi.Input<GooglePrivacyDlpV2RecordTransformationsResponse>
  recordTransformations,

  /// Mode for handling transformation errors. If left unspecified, the default mode is `TransformationErrorHandling.ThrowError`.
  required final pulumi.Input<
    GooglePrivacyDlpV2TransformationErrorHandlingResponse
  >
  transformationErrorHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageTransformations':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ImageTransformationsResponse,
            Map<String, dynamic>
          >(imageTransformations, (value) => value.toMap()),
      'infoTypeTransformations':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2InfoTypeTransformationsResponse,
            Map<String, dynamic>
          >(infoTypeTransformations, (value) => value.toMap()),
      'recordTransformations':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RecordTransformationsResponse,
            Map<String, dynamic>
          >(recordTransformations, (value) => value.toMap()),
      'transformationErrorHandling':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2TransformationErrorHandlingResponse,
            Map<String, dynamic>
          >(transformationErrorHandling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageTransformations: pulumi.decodeObjectInput(
        map['imageTransformations'],
        GooglePrivacyDlpV2ImageTransformationsResponse.fromMap,
      ),
      infoTypeTransformations: pulumi.decodeObjectInput(
        map['infoTypeTransformations'],
        GooglePrivacyDlpV2InfoTypeTransformationsResponse.fromMap,
      ),
      recordTransformations: pulumi.decodeObjectInput(
        map['recordTransformations'],
        GooglePrivacyDlpV2RecordTransformationsResponse.fromMap,
      ),
      transformationErrorHandling: pulumi.decodeObjectInput(
        map['transformationErrorHandling'],
        GooglePrivacyDlpV2TransformationErrorHandlingResponse.fromMap,
      ),
    );
  }
}
