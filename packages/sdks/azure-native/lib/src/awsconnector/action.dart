import 'package:pulumi/pulumi.dart' as pulumi;

/// Logic to apply to the filtering conditions. You can specify that, in order to satisfy the filter, a log must match all conditions or must match at least one condition.
enum Action(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aLLOW("ALLOW"),
  bLOCK("BLOCK"),
  cAPTCHA("CAPTCHA"),
  cHALLENGE("CHALLENGE"),
  cOUNT("COUNT"),
  eXCLUDEDASCOUNT("EXCLUDED_AS_COUNT");

  static Action fromValue(String value) => switch (value) {
    "ALLOW" => .aLLOW,
    "BLOCK" => .bLOCK,
    "CAPTCHA" => .cAPTCHA,
    "CHALLENGE" => .cHALLENGE,
    "COUNT" => .cOUNT,
    "EXCLUDED_AS_COUNT" => .eXCLUDEDASCOUNT,
    _ => throw ArgumentError('Unknown Action value: $value'),
  };
}
