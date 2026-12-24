// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_field_id.dart';

/// l-diversity metric, used for analysis of reidentification risk.
class const GooglePrivacyDlpV2LDiversityConfig({
  /// Set of quasi-identifiers indicating how equivalence classes are defined for the l-diversity computation. When multiple fields are specified, they are considered a single composite key.
  final pulumi.Input<List<GooglePrivacyDlpV2FieldId>?>? quasiIds,

  /// Sensitive field for computing the l-value.
  final pulumi.Input<GooglePrivacyDlpV2FieldId?>? sensitiveAttribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'quasiIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2FieldId>,
            List<Map<String, dynamic>>
          >(
            quasiIds,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2FieldId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sensitiveAttribute':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2FieldId,
            Map<String, dynamic>
          >(sensitiveAttribute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quasiIds: pulumi.decodeOptionalInput(
        map['quasiIds'],
        (value) =>
            pulumi.decodeObjectList(value, GooglePrivacyDlpV2FieldId.fromMap),
      ),
      sensitiveAttribute: pulumi.decodeOptionalObjectInput(
        map['sensitiveAttribute'],
        GooglePrivacyDlpV2FieldId.fromMap,
      ),
    );
  }
}
