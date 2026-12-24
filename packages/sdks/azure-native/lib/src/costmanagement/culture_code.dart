import 'package:pulumi/pulumi.dart' as pulumi;

/// Language in which the recipient will receive the notification,
///
/// Supported for CategoryType(s): Cost, ReservationUtilization.
enum CultureCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnUs("en-us"),
  valueJaJp("ja-jp"),
  valueZhCn("zh-cn"),
  valueDeDe("de-de"),
  valueEsEs("es-es"),
  valueFrFr("fr-fr"),
  valueItIt("it-it"),
  valueKoKr("ko-kr"),
  valuePtBr("pt-br"),
  valueRuRu("ru-ru"),
  valueZhTw("zh-tw"),
  valueCsCz("cs-cz"),
  valuePlPl("pl-pl"),
  valueTrTr("tr-tr"),
  valueDaDk("da-dk"),
  valueEnGb("en-gb"),
  valueHuHu("hu-hu"),
  valueNbNo("nb-no"),
  valueNlNl("nl-nl"),
  valuePtPt("pt-pt"),
  valueSvSe("sv-se");

  static CultureCode fromValue(String value) => switch (value) {
    "en-us" => .valueEnUs,
    "ja-jp" => .valueJaJp,
    "zh-cn" => .valueZhCn,
    "de-de" => .valueDeDe,
    "es-es" => .valueEsEs,
    "fr-fr" => .valueFrFr,
    "it-it" => .valueItIt,
    "ko-kr" => .valueKoKr,
    "pt-br" => .valuePtBr,
    "ru-ru" => .valueRuRu,
    "zh-tw" => .valueZhTw,
    "cs-cz" => .valueCsCz,
    "pl-pl" => .valuePlPl,
    "tr-tr" => .valueTrTr,
    "da-dk" => .valueDaDk,
    "en-gb" => .valueEnGb,
    "hu-hu" => .valueHuHu,
    "nb-no" => .valueNbNo,
    "nl-nl" => .valueNlNl,
    "pt-pt" => .valuePtPt,
    "sv-se" => .valueSvSe,
    _ => throw ArgumentError('Unknown CultureCode value: $value'),
  };
}
