// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_quasi_id_response.dart';
import 'google_privacy_dlp_v2_statistical_table_response.dart';

/// δ-presence metric, used to estimate how likely it is for an attacker to figure out that one given individual appears in a de-identified dataset. Similarly to the k-map metric, we cannot compute δ-presence exactly without knowing the attack dataset, so we use a statistical model instead.
class const GooglePrivacyDlpV2DeltaPresenceEstimationConfigResponse({
  /// Several auxiliary tables can be used in the analysis. Each custom_tag used to tag a quasi-identifiers field must appear in exactly one field of one auxiliary table.
  required final pulumi.Input<List<GooglePrivacyDlpV2StatisticalTableResponse>>
  auxiliaryTables,

  /// Fields considered to be quasi-identifiers. No two fields can have the same tag.
  required final pulumi.Input<List<GooglePrivacyDlpV2QuasiIdResponse>> quasiIds,

  /// ISO 3166-1 alpha-2 region code to use in the statistical modeling. Set if no column is tagged with a region-specific InfoType (like US_ZIP_5) or a region code.
  required final pulumi.Input<String> regionCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryTables':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2StatisticalTableResponse>,
            List<Map<String, dynamic>>
          >(
            auxiliaryTables,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2StatisticalTableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quasiIds':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2QuasiIdResponse>,
            List<Map<String, dynamic>>
          >(
            quasiIds,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2QuasiIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regionCode': regionCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryTables: pulumi.decodeInput(
        map['auxiliaryTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2StatisticalTableResponse.fromMap,
        ),
      ),
      quasiIds: pulumi.decodeInput(
        map['quasiIds'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2QuasiIdResponse.fromMap,
        ),
      ),
      regionCode: pulumi.decodeInput(map['regionCode'], pulumi.decodeString),
    );
  }
}
