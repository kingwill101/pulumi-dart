// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_field_id_response.dart';

/// l-diversity metric, used for analysis of reidentification risk.
class const GooglePrivacyDlpV2LDiversityConfigResponse({
  /// Set of quasi-identifiers indicating how equivalence classes are defined for the l-diversity computation. When multiple fields are specified, they are considered a single composite key.
  required final pulumi.Input<List<GooglePrivacyDlpV2FieldIdResponse>> quasiIds,

  /// Sensitive field for computing the l-value.
  required final pulumi.Input<GooglePrivacyDlpV2FieldIdResponse>
  sensitiveAttribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'quasiIds':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2FieldIdResponse>,
            List<Map<String, dynamic>>
          >(
            quasiIds,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2FieldIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sensitiveAttribute':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2FieldIdResponse,
            Map<String, dynamic>
          >(sensitiveAttribute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quasiIds: pulumi.decodeInput(
        map['quasiIds'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2FieldIdResponse.fromMap,
        ),
      ),
      sensitiveAttribute: pulumi.decodeObjectInput(
        map['sensitiveAttribute'],
        GooglePrivacyDlpV2FieldIdResponse.fromMap,
      ),
    );
  }
}
