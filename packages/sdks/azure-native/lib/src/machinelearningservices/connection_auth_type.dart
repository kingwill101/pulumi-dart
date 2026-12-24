import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication type of the connection target
enum ConnectionAuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pAT("PAT"),
  managedIdentity("ManagedIdentity"),
  usernamePassword("UsernamePassword"),
  none("None"),
  sAS("SAS"),
  accountKey("AccountKey"),
  servicePrincipal("ServicePrincipal"),
  accessKey("AccessKey"),
  apiKey("ApiKey"),
  customKeys("CustomKeys"),
  oAuth2("OAuth2"),
  aAD("AAD"),
  delegatedSAS("DelegatedSAS"),
  projectManagedIdentity("ProjectManagedIdentity"),
  accountManagedIdentity("AccountManagedIdentity"),
  userEntraToken("UserEntraToken"),
  agentUserImpersonation("AgentUserImpersonation"),
  agenticIdentityToken("AgenticIdentityToken"),
  agenticUser("AgenticUser");

  static ConnectionAuthType fromValue(String value) => switch (value) {
    "PAT" => .pAT,
    "ManagedIdentity" => .managedIdentity,
    "UsernamePassword" => .usernamePassword,
    "None" => .none,
    "SAS" => .sAS,
    "AccountKey" => .accountKey,
    "ServicePrincipal" => .servicePrincipal,
    "AccessKey" => .accessKey,
    "ApiKey" => .apiKey,
    "CustomKeys" => .customKeys,
    "OAuth2" => .oAuth2,
    "AAD" => .aAD,
    "DelegatedSAS" => .delegatedSAS,
    "ProjectManagedIdentity" => .projectManagedIdentity,
    "AccountManagedIdentity" => .accountManagedIdentity,
    "UserEntraToken" => .userEntraToken,
    "AgentUserImpersonation" => .agentUserImpersonation,
    "AgenticIdentityToken" => .agenticIdentityToken,
    "AgenticUser" => .agenticUser,
    _ => throw ArgumentError('Unknown ConnectionAuthType value: $value'),
  };
}
