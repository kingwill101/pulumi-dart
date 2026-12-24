import 'package:pulumi/pulumi.dart' as pulumi;

/// Medium of conversations used in training data. This field is being deprecated. To specify the medium to be used in training a new issue model, set the `medium` field on `filter`.
enum GoogleCloudContactcenterinsightsV1IssueModelInputDataConfigMedium(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  mediumUnspecified("MEDIUM_UNSPECIFIED"),
  phoneCall("PHONE_CALL"),
  chat("CHAT");

  static GoogleCloudContactcenterinsightsV1IssueModelInputDataConfigMedium
  fromValue(String value) => switch (value) {
    "MEDIUM_UNSPECIFIED" => .mediumUnspecified,
    "PHONE_CALL" => .phoneCall,
    "CHAT" => .chat,
    _ => throw ArgumentError(
      'Unknown GoogleCloudContactcenterinsightsV1IssueModelInputDataConfigMedium value: $value',
    ),
  };
}
