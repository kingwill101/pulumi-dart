import 'package:pulumi/pulumi.dart' as pulumi;

/// This is deprecated and has no effect. Do not use.
enum RuleActionComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("ALLOW"),
  allowWithLog("ALLOW_WITH_LOG"),
  deny("DENY"),
  denyWithLog("DENY_WITH_LOG"),
  log("LOG"),
  noAction("NO_ACTION");

  static RuleActionComputeBeta fromValue(String value) => switch (value) {
    "ALLOW" => .allow,
    "ALLOW_WITH_LOG" => .allowWithLog,
    "DENY" => .deny,
    "DENY_WITH_LOG" => .denyWithLog,
    "LOG" => .log,
    "NO_ACTION" => .noAction,
    _ => throw ArgumentError('Unknown RuleActionComputeBeta value: $value'),
  };
}
