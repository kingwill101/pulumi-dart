// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_field_transformation.dart';
import 'google_privacy_dlp_v2_record_suppression.dart';

/// A type of transformation that is applied over structured data such as a table.
class const GooglePrivacyDlpV2RecordTransformations({
  /// Transform the record by applying various field transformations.
  final pulumi.Input<List<GooglePrivacyDlpV2FieldTransformation>?>?
  fieldTransformations,

  /// Configuration defining which records get suppressed entirely. Records that match any suppression rule are omitted from the output.
  final pulumi.Input<List<GooglePrivacyDlpV2RecordSuppression>?>?
  recordSuppressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2FieldTransformation>,
            List<Map<String, dynamic>>
          >(
            fieldTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2FieldTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recordSuppressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2RecordSuppression>,
            List<Map<String, dynamic>>
          >(
            recordSuppressions,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2RecordSuppression,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldTransformations: pulumi.decodeOptionalInput(
        map['fieldTransformations'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2FieldTransformation.fromMap,
        ),
      ),
      recordSuppressions: pulumi.decodeOptionalInput(
        map['recordSuppressions'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2RecordSuppression.fromMap,
        ),
      ),
    );
  }
}
