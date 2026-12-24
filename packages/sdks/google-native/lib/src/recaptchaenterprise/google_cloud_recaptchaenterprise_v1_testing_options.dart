// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recaptchaenterprise_v1_testing_options_testing_challenge.dart';

/// Options for user acceptance testing.
class const GoogleCloudRecaptchaenterpriseV1TestingOptions({
  /// Optional. For challenge-based keys only (CHECKBOX, INVISIBLE), all challenge requests for this site will return nocaptcha if NOCAPTCHA, or an unsolvable challenge if CHALLENGE.
  final pulumi.Input<
    GoogleCloudRecaptchaenterpriseV1TestingOptionsTestingChallenge?
  >?
  testingChallenge,

  /// Optional. All assessments for this Key will return this score. Must be between 0 (likely not legitimate) and 1 (likely legitimate) inclusive.
  final pulumi.Input<double?>? testingScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'testingChallenge':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecaptchaenterpriseV1TestingOptionsTestingChallenge,
            String
          >(testingChallenge, (value) => value.wireValue),
      'testingScore': ?testingScore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      testingChallenge: pulumi.decodeEnumOptionalInput(
        map['testingChallenge'],
        GoogleCloudRecaptchaenterpriseV1TestingOptionsTestingChallenge
            .fromValue,
      ),
      testingScore: pulumi.decodeOptionalInput(
        map['testingScore'],
        pulumi.decodeNumber,
      ),
    );
  }
}
