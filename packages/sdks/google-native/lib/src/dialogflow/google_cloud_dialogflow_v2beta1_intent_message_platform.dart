import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The platform that this message is intended for.
enum GoogleCloudDialogflowV2beta1IntentMessagePlatform(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  platformUnspecified("PLATFORM_UNSPECIFIED"),
  facebook("FACEBOOK"),
  slack("SLACK"),
  telegram("TELEGRAM"),
  kik("KIK"),
  skype("SKYPE"),
  line("LINE"),
  viber("VIBER"),
  actionsOnGoogle("ACTIONS_ON_GOOGLE"),
  telephony("TELEPHONY"),
  googleHangouts("GOOGLE_HANGOUTS");

  static GoogleCloudDialogflowV2beta1IntentMessagePlatform fromValue(
    String value,
  ) => switch (value) {
    "PLATFORM_UNSPECIFIED" => .platformUnspecified,
    "FACEBOOK" => .facebook,
    "SLACK" => .slack,
    "TELEGRAM" => .telegram,
    "KIK" => .kik,
    "SKYPE" => .skype,
    "LINE" => .line,
    "VIBER" => .viber,
    "ACTIONS_ON_GOOGLE" => .actionsOnGoogle,
    "TELEPHONY" => .telephony,
    "GOOGLE_HANGOUTS" => .googleHangouts,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1IntentMessagePlatform value: $value',
    ),
  };
}
