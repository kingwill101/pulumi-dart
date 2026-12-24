import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies the type of viewer that is used when opening the URL. Defaults to opening via web browser.
enum GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemOpenUrlActionUrlTypeHint(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  urlTypeHintUnspecified("URL_TYPE_HINT_UNSPECIFIED"),
  ampAction("AMP_ACTION"),
  ampContent("AMP_CONTENT");

  static GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemOpenUrlActionUrlTypeHint
  fromValue(String value) => switch (value) {
    "URL_TYPE_HINT_UNSPECIFIED" => .urlTypeHintUnspecified,
    "AMP_ACTION" => .ampAction,
    "AMP_CONTENT" => .ampContent,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemOpenUrlActionUrlTypeHint value: $value',
    ),
  };
}
