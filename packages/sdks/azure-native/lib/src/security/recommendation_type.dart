import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of IoT Security recommendation.
enum RecommendationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ioTACRAuthentication("IoT_ACRAuthentication"),
  ioTAgentSendsUnutilizedMessages("IoT_AgentSendsUnutilizedMessages"),
  ioTBaseline("IoT_Baseline"),
  ioTEdgeHubMemOptimize("IoT_EdgeHubMemOptimize"),
  ioTEdgeLoggingOptions("IoT_EdgeLoggingOptions"),
  ioTInconsistentModuleSettings("IoT_InconsistentModuleSettings"),
  ioTInstallAgent("IoT_InstallAgent"),
  ioTIPFilterDenyAll("IoT_IPFilter_DenyAll"),
  ioTIPFilterPermissiveRule("IoT_IPFilter_PermissiveRule"),
  ioTOpenPorts("IoT_OpenPorts"),
  ioTPermissiveFirewallPolicy("IoT_PermissiveFirewallPolicy"),
  ioTPermissiveInputFirewallRules("IoT_PermissiveInputFirewallRules"),
  ioTPermissiveOutputFirewallRules("IoT_PermissiveOutputFirewallRules"),
  ioTPrivilegedDockerOptions("IoT_PrivilegedDockerOptions"),
  ioTSharedCredentials("IoT_SharedCredentials"),
  ioTVulnerableTLSCipherSuite("IoT_VulnerableTLSCipherSuite");

  static RecommendationType fromValue(String value) => switch (value) {
    "IoT_ACRAuthentication" => .ioTACRAuthentication,
    "IoT_AgentSendsUnutilizedMessages" => .ioTAgentSendsUnutilizedMessages,
    "IoT_Baseline" => .ioTBaseline,
    "IoT_EdgeHubMemOptimize" => .ioTEdgeHubMemOptimize,
    "IoT_EdgeLoggingOptions" => .ioTEdgeLoggingOptions,
    "IoT_InconsistentModuleSettings" => .ioTInconsistentModuleSettings,
    "IoT_InstallAgent" => .ioTInstallAgent,
    "IoT_IPFilter_DenyAll" => .ioTIPFilterDenyAll,
    "IoT_IPFilter_PermissiveRule" => .ioTIPFilterPermissiveRule,
    "IoT_OpenPorts" => .ioTOpenPorts,
    "IoT_PermissiveFirewallPolicy" => .ioTPermissiveFirewallPolicy,
    "IoT_PermissiveInputFirewallRules" => .ioTPermissiveInputFirewallRules,
    "IoT_PermissiveOutputFirewallRules" => .ioTPermissiveOutputFirewallRules,
    "IoT_PrivilegedDockerOptions" => .ioTPrivilegedDockerOptions,
    "IoT_SharedCredentials" => .ioTSharedCredentials,
    "IoT_VulnerableTLSCipherSuite" => .ioTVulnerableTLSCipherSuite,
    _ => throw ArgumentError('Unknown RecommendationType value: $value'),
  };
}
