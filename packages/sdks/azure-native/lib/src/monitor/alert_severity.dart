import 'package:pulumi/pulumi.dart' as pulumi;

/// The severity of triggered alert.
enum AlertSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sev0("Sev0"),
  sev1("Sev1"),
  sev2("Sev2"),
  sev3("Sev3"),
  sev4("Sev4");

  static AlertSeverity fromValue(String value) => switch (value) {
    "Sev0" => .sev0,
    "Sev1" => .sev1,
    "Sev2" => .sev2,
    "Sev3" => .sev3,
    "Sev4" => .sev4,
    _ => throw ArgumentError('Unknown AlertSeverity value: $value'),
  };
}
