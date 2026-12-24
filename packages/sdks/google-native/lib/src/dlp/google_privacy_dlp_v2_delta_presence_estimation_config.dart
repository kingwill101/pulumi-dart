// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_quasi_id.dart';
import 'google_privacy_dlp_v2_statistical_table.dart';

/// δ-presence metric, used to estimate how likely it is for an attacker to figure out that one given individual appears in a de-identified dataset. Similarly to the k-map metric, we cannot compute δ-presence exactly without knowing the attack dataset, so we use a statistical model instead.
class const GooglePrivacyDlpV2DeltaPresenceEstimationConfig({
  /// Several auxiliary tables can be used in the analysis. Each custom_tag used to tag a quasi-identifiers field must appear in exactly one field of one auxiliary table.
  final pulumi.Input<List<GooglePrivacyDlpV2StatisticalTable>?>?
  auxiliaryTables,

  /// Fields considered to be quasi-identifiers. No two fields can have the same tag.
  required final pulumi.Input<List<GooglePrivacyDlpV2QuasiId>> quasiIds,

  /// ISO 3166-1 alpha-2 region code to use in the statistical modeling. Set if no column is tagged with a region-specific InfoType (like US_ZIP_5) or a region code.
  final pulumi.Input<String?>? regionCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2StatisticalTable>,
            List<Map<String, dynamic>>
          >(
            auxiliaryTables,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2StatisticalTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quasiIds':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2QuasiId>,
            List<Map<String, dynamic>>
          >(
            quasiIds,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2QuasiId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regionCode': ?regionCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryTables: pulumi.decodeOptionalInput(
        map['auxiliaryTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2StatisticalTable.fromMap,
        ),
      ),
      quasiIds: pulumi.decodeInput(
        map['quasiIds'],
        (value) =>
            pulumi.decodeObjectList(value, GooglePrivacyDlpV2QuasiId.fromMap),
      ),
      regionCode: pulumi.decodeOptionalInput(
        map['regionCode'],
        pulumi.decodeString,
      ),
    );
  }
}
