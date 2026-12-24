import 'package:pulumi/pulumi.dart' as pulumi;

/// The list of Antivirus solutions currently provided.
enum AntivirusSolutions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  defender("Defender"),
  clamAv("ClamAv");

  static AntivirusSolutions fromValue(String value) => switch (value) {
    "Defender" => .defender,
    "ClamAv" => .clamAv,
    _ => throw ArgumentError('Unknown AntivirusSolutions value: $value'),
  };
}
