import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum AuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bASICAUTH("BASIC_AUTH"),
  cODECONNECTIONS("CODECONNECTIONS"),
  oAUTH("OAUTH"),
  pERSONALACCESSTOKEN("PERSONAL_ACCESS_TOKEN");

  static AuthType fromValue(String value) => switch (value) {
    "BASIC_AUTH" => .bASICAUTH,
    "CODECONNECTIONS" => .cODECONNECTIONS,
    "OAUTH" => .oAUTH,
    "PERSONAL_ACCESS_TOKEN" => .pERSONALACCESSTOKEN,
    _ => throw ArgumentError('Unknown AuthType value: $value'),
  };
}
