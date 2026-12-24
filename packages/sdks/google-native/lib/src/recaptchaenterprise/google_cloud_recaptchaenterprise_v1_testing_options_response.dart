// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options for user acceptance testing.
class const GoogleCloudRecaptchaenterpriseV1TestingOptionsResponse({
  /// Optional. For challenge-based keys only (CHECKBOX, INVISIBLE), all challenge requests for this site will return nocaptcha if NOCAPTCHA, or an unsolvable challenge if CHALLENGE.
  required final pulumi.Input<String> testingChallenge,

  /// Optional. All assessments for this Key will return this score. Must be between 0 (likely not legitimate) and 1 (likely legitimate) inclusive.
  required final pulumi.Input<double> testingScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'testingChallenge': testingChallenge,
      'testingScore': testingScore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      testingChallenge: pulumi.decodeInput(
        map['testingChallenge'],
        pulumi.decodeString,
      ),
      testingScore: pulumi.decodeInput(
        map['testingScore'],
        pulumi.decodeNumber,
      ),
    );
  }
}
