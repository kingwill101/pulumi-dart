import 'package:pulumi/pulumi.dart' as pulumi;

/// The alert rule severity.
enum Severity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSev0("Sev0"),
  valueSev1("Sev1"),
  valueSev2("Sev2"),
  valueSev3("Sev3"),
  valueSev4("Sev4");

  static Severity fromValue(String value) => switch (value) {
    "Sev0" => .valueSev0,
    "Sev1" => .valueSev1,
    "Sev2" => .valueSev2,
    "Sev3" => .valueSev3,
    "Sev4" => .valueSev4,
    _ => throw ArgumentError('Unknown Severity value: $value'),
  };
}
