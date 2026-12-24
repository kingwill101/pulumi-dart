// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value_response.dart';

/// A tuple of values for the quasi-identifier columns.
class const GooglePrivacyDlpV2DeltaPresenceEstimationQuasiIdValuesResponse({
  /// The estimated probability that a given individual sharing these quasi-identifier values is in the dataset. This value, typically called δ, is the ratio between the number of records in the dataset with these quasi-identifier values, and the total number of individuals (inside *and* outside the dataset) with these quasi-identifier values. For example, if there are 15 individuals in the dataset who share the same quasi-identifier values, and an estimated 100 people in the entire population with these values, then δ is 0.15.
  required final pulumi.Input<double> estimatedProbability,

  /// The quasi-identifier values.
  required final pulumi.Input<List<GooglePrivacyDlpV2ValueResponse>>
  quasiIdsValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'estimatedProbability': estimatedProbability,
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
      estimatedProbability: pulumi.decodeInput(
        map['estimatedProbability'],
        pulumi.decodeNumber,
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
