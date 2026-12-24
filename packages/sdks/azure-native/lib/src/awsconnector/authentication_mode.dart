import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum AuthenticationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aPI("API"),
  aPIANDCONFIGMAP("API_AND_CONFIG_MAP"),
  cONFIGMAP("CONFIG_MAP");

  static AuthenticationMode fromValue(String value) => switch (value) {
    "API" => .aPI,
    "API_AND_CONFIG_MAP" => .aPIANDCONFIGMAP,
    "CONFIG_MAP" => .cONFIGMAP,
    _ => throw ArgumentError('Unknown AuthenticationMode value: $value'),
  };
}
