import 'package:pulumi/pulumi.dart' as pulumi;

/// WCF relay type.
enum Relaytype(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNetTcp("NetTcp"),
  valueHttp("Http");

  static Relaytype fromValue(String value) => switch (value) {
    "NetTcp" => .valueNetTcp,
    "Http" => .valueHttp,
    _ => throw ArgumentError('Unknown Relaytype value: $value'),
  };
}
