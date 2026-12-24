import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. What type of media is the content (ie "audio").
enum GoogleCloudDialogflowV2beta1IntentMessageMediaContentMediaType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  responseMediaTypeUnspecified("RESPONSE_MEDIA_TYPE_UNSPECIFIED"),
  audio("AUDIO");

  static GoogleCloudDialogflowV2beta1IntentMessageMediaContentMediaType
  fromValue(String value) => switch (value) {
    "RESPONSE_MEDIA_TYPE_UNSPECIFIED" => .responseMediaTypeUnspecified,
    "AUDIO" => .audio,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1IntentMessageMediaContentMediaType value: $value',
    ),
  };
}
