import 'package:pulumi/pulumi.dart' as pulumi;

/// Denotes the type of probe. Can be Liveness or Startup, Readiness probe is not supported in sessions. Type must be unique for each probe within the context of a list of probes (SessionProbes).
enum SessionProbeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLiveness("Liveness"),
  valueStartup("Startup");

  static SessionProbeType fromValue(String value) => switch (value) {
    "Liveness" => .valueLiveness,
    "Startup" => .valueStartup,
    _ => throw ArgumentError('Unknown SessionProbeType value: $value'),
  };
}
