import 'package:pulumi/pulumi.dart' as pulumi;

enum IntentDefaultResponsePlatformsItemDialogflowV2beta1(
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

  static IntentDefaultResponsePlatformsItemDialogflowV2beta1 fromValue(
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
      'Unknown IntentDefaultResponsePlatformsItemDialogflowV2beta1 value: $value',
    ),
  };
}
