// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_field_transformation_response.dart';
import 'google_privacy_dlp_v2_record_suppression_response.dart';

/// A type of transformation that is applied over structured data such as a table.
class const GooglePrivacyDlpV2RecordTransformationsResponse({
  /// Transform the record by applying various field transformations.
  required final pulumi.Input<
    List<GooglePrivacyDlpV2FieldTransformationResponse>
  >
  fieldTransformations,

  /// Configuration defining which records get suppressed entirely. Records that match any suppression rule are omitted from the output.
  required final pulumi.Input<List<GooglePrivacyDlpV2RecordSuppressionResponse>>
  recordSuppressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldTransformations':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2FieldTransformationResponse>,
            List<Map<String, dynamic>>
          >(
            fieldTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2FieldTransformationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recordSuppressions':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2RecordSuppressionResponse>,
            List<Map<String, dynamic>>
          >(
            recordSuppressions,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2RecordSuppressionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldTransformations: pulumi.decodeInput(
        map['fieldTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2FieldTransformationResponse.fromMap,
        ),
      ),
      recordSuppressions: pulumi.decodeInput(
        map['recordSuppressions'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2RecordSuppressionResponse.fromMap,
        ),
      ),
    );
  }
}
