import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type.
enum AuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssignedIdentity("systemAssignedIdentity"),
  valueUserAssignedIdentity("userAssignedIdentity"),
  valueServicePrincipalSecret("servicePrincipalSecret"),
  valueServicePrincipalCertificate("servicePrincipalCertificate"),
  valueSecret("secret"),
  valueAccessKey("accessKey"),
  valueUserAccount("userAccount"),
  valueEasyAuthMicrosoftEntraID("easyAuthMicrosoftEntraID");

  static AuthType fromValue(String value) => switch (value) {
    "systemAssignedIdentity" => .valueSystemAssignedIdentity,
    "userAssignedIdentity" => .valueUserAssignedIdentity,
    "servicePrincipalSecret" => .valueServicePrincipalSecret,
    "servicePrincipalCertificate" => .valueServicePrincipalCertificate,
    "secret" => .valueSecret,
    "accessKey" => .valueAccessKey,
    "userAccount" => .valueUserAccount,
    "easyAuthMicrosoftEntraID" => .valueEasyAuthMicrosoftEntraID,
    _ => throw ArgumentError('Unknown AuthType value: $value'),
  };
}
