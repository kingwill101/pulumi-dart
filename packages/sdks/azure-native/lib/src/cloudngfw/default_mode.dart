import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode for default rules creation
enum DefaultMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPS("IPS"),
  valueFIREWALL("FIREWALL"),
  valueNONE("NONE");

  static DefaultMode fromValue(String value) => switch (value) {
    "IPS" => .valueIPS,
    "FIREWALL" => .valueFIREWALL,
    "NONE" => .valueNONE,
    _ => throw ArgumentError('Unknown DefaultMode value: $value'),
  };
}
