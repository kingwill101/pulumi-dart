// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value_frequency_response.dart';
import 'google_privacy_dlp_v2_value_response.dart';

/// The set of columns' values that share the same ldiversity value.
class const GooglePrivacyDlpV2LDiversityEquivalenceClassResponse({
  /// Size of the k-anonymity equivalence class.
  required final pulumi.Input<String> equivalenceClassSize,

  /// Number of distinct sensitive values in this equivalence class.
  required final pulumi.Input<String> numDistinctSensitiveValues,

  /// Quasi-identifier values defining the k-anonymity equivalence class. The order is always the same as the original request.
  required final pulumi.Input<List<GooglePrivacyDlpV2ValueResponse>>
  quasiIdsValues,

  /// Estimated frequencies of top sensitive values.
  required final pulumi.Input<List<GooglePrivacyDlpV2ValueFrequencyResponse>>
  topSensitiveValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'equivalenceClassSize': equivalenceClassSize,
      'numDistinctSensitiveValues': numDistinctSensitiveValues,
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
      'topSensitiveValues':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2ValueFrequencyResponse>,
            List<Map<String, dynamic>>
          >(
            topSensitiveValues,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ValueFrequencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      equivalenceClassSize: pulumi.decodeInput(
        map['equivalenceClassSize'],
        pulumi.decodeString,
      ),
      numDistinctSensitiveValues: pulumi.decodeInput(
        map['numDistinctSensitiveValues'],
        pulumi.decodeString,
      ),
      quasiIdsValues: pulumi.decodeInput(
        map['quasiIdsValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ValueResponse.fromMap,
        ),
      ),
      topSensitiveValues: pulumi.decodeInput(
        map['topSensitiveValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ValueFrequencyResponse.fromMap,
        ),
      ),
    );
  }
}
