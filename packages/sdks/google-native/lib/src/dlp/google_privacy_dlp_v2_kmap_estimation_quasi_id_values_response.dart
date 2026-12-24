// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value_response.dart';

/// A tuple of values for the quasi-identifier columns.
class const GooglePrivacyDlpV2KMapEstimationQuasiIdValuesResponse({
  /// The estimated anonymity for these quasi-identifier values.
  required final pulumi.Input<String> estimatedAnonymity,

  /// The quasi-identifier values.
  required final pulumi.Input<List<GooglePrivacyDlpV2ValueResponse>>
  quasiIdsValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'estimatedAnonymity': estimatedAnonymity,
      'quasiIdsValues':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2ValueResponse>,
            List<Map<String, dynamic>>
          >(
            quasiIdsValues,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ValueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      estimatedAnonymity: pulumi.decodeInput(
        map['estimatedAnonymity'],
        pulumi.decodeString,
      ),
      quasiIdsValues: pulumi.decodeInput(
        map['quasiIdsValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ValueResponse.fromMap,
        ),
      ),
    );
  }
}
