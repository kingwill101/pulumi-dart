import 'package:pulumi/pulumi.dart' as pulumi;

/// Tactic of the assessment
enum Tactics(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReconnaissance("Reconnaissance"),
  valueResourceDevelopment("Resource Development"),
  valueInitialAccess("Initial Access"),
  valueExecution("Execution"),
  valuePersistence("Persistence"),
  valuePrivilegeEscalation("Privilege Escalation"),
  valueDefenseEvasion("Defense Evasion"),
  valueCredentialAccess("Credential Access"),
  valueDiscovery("Discovery"),
  valueLateralMovement("Lateral Movement"),
  valueCollection("Collection"),
  valueCommandAndControl("Command and Control"),
  valueExfiltration("Exfiltration"),
  valueImpact("Impact");

  static Tactics fromValue(String value) => switch (value) {
    "Reconnaissance" => .valueReconnaissance,
    "Resource Development" => .valueResourceDevelopment,
    "Initial Access" => .valueInitialAccess,
    "Execution" => .valueExecution,
    "Persistence" => .valuePersistence,
    "Privilege Escalation" => .valuePrivilegeEscalation,
    "Defense Evasion" => .valueDefenseEvasion,
    "Credential Access" => .valueCredentialAccess,
    "Discovery" => .valueDiscovery,
    "Lateral Movement" => .valueLateralMovement,
    "Collection" => .valueCollection,
    "Command and Control" => .valueCommandAndControl,
    "Exfiltration" => .valueExfiltration,
    "Impact" => .valueImpact,
    _ => throw ArgumentError('Unknown Tactics value: $value'),
  };
}
