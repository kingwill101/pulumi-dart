import 'package:pulumi/pulumi.dart' as pulumi;

/// Language in which the recipient will receive the notification
enum CultureCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enUs("en-us"),
  jaJp("ja-jp"),
  zhCn("zh-cn"),
  deDe("de-de"),
  esEs("es-es"),
  frFr("fr-fr"),
  itIt("it-it"),
  koKr("ko-kr"),
  ptBr("pt-br"),
  ruRu("ru-ru"),
  zhTw("zh-tw"),
  csCz("cs-cz"),
  plPl("pl-pl"),
  trTr("tr-tr"),
  daDk("da-dk"),
  enGb("en-gb"),
  huHu("hu-hu"),
  nbNo("nb-no"),
  nlNl("nl-nl"),
  ptPt("pt-pt"),
  svSe("sv-se");

  static CultureCode fromValue(String value) => switch (value) {
    "en-us" => .enUs,
    "ja-jp" => .jaJp,
    "zh-cn" => .zhCn,
    "de-de" => .deDe,
    "es-es" => .esEs,
    "fr-fr" => .frFr,
    "it-it" => .itIt,
    "ko-kr" => .koKr,
    "pt-br" => .ptBr,
    "ru-ru" => .ruRu,
    "zh-tw" => .zhTw,
    "cs-cz" => .csCz,
    "pl-pl" => .plPl,
    "tr-tr" => .trTr,
    "da-dk" => .daDk,
    "en-gb" => .enGb,
    "hu-hu" => .huHu,
    "nb-no" => .nbNo,
    "nl-nl" => .nlNl,
    "pt-pt" => .ptPt,
    "sv-se" => .svSe,
    _ => throw ArgumentError('Unknown CultureCode value: $value'),
  };
}
