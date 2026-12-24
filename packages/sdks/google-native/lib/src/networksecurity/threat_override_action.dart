import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Threat action override. For some threat types, only a subset of actions applies.
enum ThreatOverrideAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  threatActionUnspecified("THREAT_ACTION_UNSPECIFIED"),
  defaultAction("DEFAULT_ACTION"),
  allow("ALLOW"),
  alert("ALERT"),
  deny("DENY");

  static ThreatOverrideAction fromValue(String value) => switch (value) {
    "THREAT_ACTION_UNSPECIFIED" => .threatActionUnspecified,
    "DEFAULT_ACTION" => .defaultAction,
    "ALLOW" => .allow,
    "ALERT" => .alert,
    "DENY" => .deny,
    _ => throw ArgumentError('Unknown ThreatOverrideAction value: $value'),
  };
}
