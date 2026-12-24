import 'package:pulumi/pulumi.dart' as pulumi;

/// Polarization. e.g. (RHCP, LHCP).
enum Polarization(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRHCP("RHCP"),
  valueLHCP("LHCP"),
  valueLinearVertical("linearVertical"),
  valueLinearHorizontal("linearHorizontal");

  static Polarization fromValue(String value) => switch (value) {
    "RHCP" => .valueRHCP,
    "LHCP" => .valueLHCP,
    "linearVertical" => .valueLinearVertical,
    "linearHorizontal" => .valueLinearHorizontal,
    _ => throw ArgumentError('Unknown Polarization value: $value'),
  };
}
