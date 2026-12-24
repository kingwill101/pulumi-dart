import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of enablement for localDNS.
enum LocalDNSMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePreferred("Preferred"),
  valueRequired("Required"),
  valueDisabled("Disabled");

  static LocalDNSMode fromValue(String value) => switch (value) {
    "Preferred" => .valuePreferred,
    "Required" => .valueRequired,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown LocalDNSMode value: $value'),
  };
}
