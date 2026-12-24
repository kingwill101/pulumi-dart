import 'package:pulumi/pulumi.dart' as pulumi;

enum IntentDefaultResponsePlatformsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  platformUnspecified("PLATFORM_UNSPECIFIED"),
  facebook("FACEBOOK"),
  slack("SLACK"),
  telegram("TELEGRAM"),
  kik("KIK"),
  skype("SKYPE"),
  line("LINE"),
  viber("VIBER"),
  actionsOnGoogle("ACTIONS_ON_GOOGLE"),
  googleHangouts("GOOGLE_HANGOUTS");

  static IntentDefaultResponsePlatformsItem fromValue(String value) =>
      switch (value) {
        "PLATFORM_UNSPECIFIED" => .platformUnspecified,
        "FACEBOOK" => .facebook,
        "SLACK" => .slack,
        "TELEGRAM" => .telegram,
        "KIK" => .kik,
        "SKYPE" => .skype,
        "LINE" => .line,
        "VIBER" => .viber,
        "ACTIONS_ON_GOOGLE" => .actionsOnGoogle,
        "GOOGLE_HANGOUTS" => .googleHangouts,
        _ => throw ArgumentError(
          'Unknown IntentDefaultResponsePlatformsItem value: $value',
        ),
      };
}
