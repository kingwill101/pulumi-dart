// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_field_id_response.dart';
import 'google_privacy_dlp_v2_info_type_transformations_response.dart';
import 'google_privacy_dlp_v2_primitive_transformation_response.dart';
import 'google_privacy_dlp_v2_record_condition_response.dart';

/// The transformation to apply to the field.
class const GooglePrivacyDlpV2FieldTransformationResponse({
  /// Only apply the transformation if the condition evaluates to true for the given `RecordCondition`. The conditions are allowed to reference fields that are not used in the actual transformation. Example Use Cases: - Apply a different bucket transformation to an age column if the zip code column for the same record is within a specific range. - Redact a field if the date of birth field is greater than 85.
  required final pulumi.Input<GooglePrivacyDlpV2RecordConditionResponse>
  condition,

  /// Input field(s) to apply the transformation to. When you have columns that reference their position within a list, omit the index from the FieldId. FieldId name matching ignores the index. For example, instead of "contact.nums[0].type", use "contact.nums.type".
  required final pulumi.Input<List<GooglePrivacyDlpV2FieldIdResponse>> fields,

  /// Treat the contents of the field as free text, and selectively transform content that matches an `InfoType`.
  required final pulumi.Input<GooglePrivacyDlpV2InfoTypeTransformationsResponse>
  infoTypeTransformations,

  /// Apply the transformation to the entire field.
  required final pulumi.Input<GooglePrivacyDlpV2PrimitiveTransformationResponse>
  primitiveTransformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2RecordConditionResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'fields':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2FieldIdResponse>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2FieldIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'infoTypeTransformations':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2InfoTypeTransformationsResponse,
            Map<String, dynamic>
          >(infoTypeTransformations, (value) => value.toMap()),
      'primitiveTransformation':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2PrimitiveTransformationResponse,
            Map<String, dynamic>
          >(primitiveTransformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GooglePrivacyDlpV2RecordConditionResponse.fromMap,
      ),
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2FieldIdResponse.fromMap,
        ),
      ),
      infoTypeTransformations: pulumi.decodeObjectInput(
        map['infoTypeTransformations'],
        GooglePrivacyDlpV2InfoTypeTransformationsResponse.fromMap,
      ),
      primitiveTransformation: pulumi.decodeObjectInput(
        map['primitiveTransformation'],
        GooglePrivacyDlpV2PrimitiveTransformationResponse.fromMap,
      ),
    );
  }
}
