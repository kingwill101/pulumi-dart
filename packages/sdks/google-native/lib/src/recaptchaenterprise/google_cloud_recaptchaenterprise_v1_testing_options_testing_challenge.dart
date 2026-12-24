import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. For challenge-based keys only (CHECKBOX, INVISIBLE), all challenge requests for this site will return nocaptcha if NOCAPTCHA, or an unsolvable challenge if CHALLENGE.
enum GoogleCloudRecaptchaenterpriseV1TestingOptionsTestingChallenge(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  testingChallengeUnspecified("TESTING_CHALLENGE_UNSPECIFIED"),
  nocaptcha("NOCAPTCHA"),
  unsolvableChallenge("UNSOLVABLE_CHALLENGE");

  static GoogleCloudRecaptchaenterpriseV1TestingOptionsTestingChallenge
  fromValue(String value) => switch (value) {
    "TESTING_CHALLENGE_UNSPECIFIED" => .testingChallengeUnspecified,
    "NOCAPTCHA" => .nocaptcha,
    "UNSOLVABLE_CHALLENGE" => .unsolvableChallenge,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRecaptchaenterpriseV1TestingOptionsTestingChallenge value: $value',
    ),
  };
}
