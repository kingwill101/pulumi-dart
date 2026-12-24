// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainsDomain({
  /// Set to `true` to only return domains whose DNS is managed by Microsoft 365. Defaults to `false`.
  required final pulumi.Input<bool> adminManaged,

  /// The authentication type of the domain. Possible values include `Managed` or `Federated`.
  required final pulumi.Input<String> authenticationType,

  /// Whether this is the default domain that is used for user creation.
  required final pulumi.Input<bool> default_,

  /// The name of the domain.
  required final pulumi.Input<String> domainName,

  /// Whether this is the initial domain created by Azure Active Directory.
  required final pulumi.Input<bool> initial,

  /// Whether the domain is a verified root domain (not a subdomain).
  required final pulumi.Input<bool> root,

  /// A list of capabilities / services supported by the domain. Possible values include `Email`, `Sharepoint`, `EmailInternalRelayOnly`, `OfficeCommunicationsOnline`, `SharePointDefaultDomain`, `FullRedelegation`, `SharePointPublic`, `OrgIdAuthentication`, `Yammer` and `Intune`.
  required final pulumi.Input<List<String>> supportedServices,

  /// Whether the domain has completed domain ownership verification.
  required final pulumi.Input<bool> verified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminManaged': adminManaged,
      'authenticationType': authenticationType,
      'default': default_,
      'domainName': domainName,
      'initial': initial,
      'root': root,
      'supportedServices': supportedServices,
      'verified': verified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminManaged: pulumi.decodeInput(map['adminManaged'], pulumi.decodeBool),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      default_: pulumi.decodeInput(map['default'], pulumi.decodeBool),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      initial: pulumi.decodeInput(map['initial'], pulumi.decodeBool),
      root: pulumi.decodeInput(map['root'], pulumi.decodeBool),
      supportedServices: pulumi.decodeInput(
        map['supportedServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verified: pulumi.decodeInput(map['verified'], pulumi.decodeBool),
    );
  }
}
