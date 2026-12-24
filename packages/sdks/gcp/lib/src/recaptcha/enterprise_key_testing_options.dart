// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseKeyTestingOptions({
  /// For challenge-based keys only (CHECKBOX, INVISIBLE), all challenge requests for this site will return nocaptcha if NOCAPTCHA, or an unsolvable challenge if UNSOLVABLE_CHALLENGE. Possible values: TESTING_CHALLENGE_UNSPECIFIED, NOCAPTCHA, UNSOLVABLE_CHALLENGE
  final pulumi.Input<String?>? testingChallenge,

  /// All assessments for this Key will return this score. Must be between 0 (likely not legitimate) and 1 (likely legitimate) inclusive.
  final pulumi.Input<double?>? testingScore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'testingChallenge': ?testingChallenge,
      'testingScore': ?testingScore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      testingChallenge: pulumi.decodeOptionalInput(
        map['testingChallenge'],
        pulumi.decodeString,
      ),
      testingScore: pulumi.decodeOptionalInput(
        map['testingScore'],
        pulumi.decodeNumber,
      ),
    );
  }
}
