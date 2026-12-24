import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of probe.
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLiveness("Liveness"),
  valueReadiness("Readiness"),
  valueStartup("Startup");

  static Type fromValue(String value) => switch (value) {
    "Liveness" => .valueLiveness,
    "Readiness" => .valueReadiness,
    "Startup" => .valueStartup,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
