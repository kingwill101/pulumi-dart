import 'package:pulumi/pulumi.dart' as pulumi;

/// The severity for alerts created by this alert rule.
enum AttackTactic(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReconnaissance("Reconnaissance"),
  valueResourceDevelopment("ResourceDevelopment"),
  valueInitialAccess("InitialAccess"),
  valueExecution("Execution"),
  valuePersistence("Persistence"),
  valuePrivilegeEscalation("PrivilegeEscalation"),
  valueDefenseEvasion("DefenseEvasion"),
  valueCredentialAccess("CredentialAccess"),
  valueDiscovery("Discovery"),
  valueLateralMovement("LateralMovement"),
  valueCollection("Collection"),
  valueExfiltration("Exfiltration"),
  valueCommandAndControl("CommandAndControl"),
  valueImpact("Impact"),
  valuePreAttack("PreAttack"),
  valueImpairProcessControl("ImpairProcessControl"),
  valueInhibitResponseFunction("InhibitResponseFunction");

  static AttackTactic fromValue(String value) => switch (value) {
    "Reconnaissance" => .valueReconnaissance,
    "ResourceDevelopment" => .valueResourceDevelopment,
    "InitialAccess" => .valueInitialAccess,
    "Execution" => .valueExecution,
    "Persistence" => .valuePersistence,
    "PrivilegeEscalation" => .valuePrivilegeEscalation,
    "DefenseEvasion" => .valueDefenseEvasion,
    "CredentialAccess" => .valueCredentialAccess,
    "Discovery" => .valueDiscovery,
    "LateralMovement" => .valueLateralMovement,
    "Collection" => .valueCollection,
    "Exfiltration" => .valueExfiltration,
    "CommandAndControl" => .valueCommandAndControl,
    "Impact" => .valueImpact,
    "PreAttack" => .valuePreAttack,
    "ImpairProcessControl" => .valueImpairProcessControl,
    "InhibitResponseFunction" => .valueInhibitResponseFunction,
    _ => throw ArgumentError('Unknown AttackTactic value: $value'),
  };
}
