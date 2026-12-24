// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_sensitivity_score_score.dart';

/// Score is calculated from of all elements in the data profile. A higher level means the data is more sensitive.
class const GooglePrivacyDlpV2SensitivityScore({
  /// The sensitivity score applied to the resource.
  final pulumi.Input<GooglePrivacyDlpV2SensitivityScoreScore?>? score,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'score':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2SensitivityScoreScore,
            String
          >(score, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      score: pulumi.decodeEnumOptionalInput(
        map['score'],
        GooglePrivacyDlpV2SensitivityScoreScore.fromValue,
      ),
    );
  }
}
