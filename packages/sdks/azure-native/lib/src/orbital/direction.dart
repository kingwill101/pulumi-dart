import 'package:pulumi/pulumi.dart' as pulumi;

/// Direction (Uplink or Downlink).
enum Direction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUplink("Uplink"),
  valueDownlink("Downlink");

  static Direction fromValue(String value) => switch (value) {
    "Uplink" => .valueUplink,
    "Downlink" => .valueDownlink,
    _ => throw ArgumentError('Unknown Direction value: $value'),
  };
}
