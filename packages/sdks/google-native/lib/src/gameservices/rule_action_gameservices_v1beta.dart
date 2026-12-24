import 'package:pulumi/pulumi.dart' as pulumi;

/// Required
enum RuleActionGameservicesV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noAction("NO_ACTION"),
  allow("ALLOW"),
  allowWithLog("ALLOW_WITH_LOG"),
  deny("DENY"),
  denyWithLog("DENY_WITH_LOG"),
  log("LOG");

  static RuleActionGameservicesV1beta fromValue(String value) =>
      switch (value) {
        "NO_ACTION" => .noAction,
        "ALLOW" => .allow,
        "ALLOW_WITH_LOG" => .allowWithLog,
        "DENY" => .deny,
        "DENY_WITH_LOG" => .denyWithLog,
        "LOG" => .log,
        _ => throw ArgumentError(
          'Unknown RuleActionGameservicesV1beta value: $value',
        ),
      };
}
