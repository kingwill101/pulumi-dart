// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceSettingActiveDirectoryConfig({
  /// The secret manager key storing the administrator credential. (e.g., projects/{project}/secrets/{secret}).
  required final pulumi.Input<String> adminCredentialSecretName,

  /// Domain controller IPv4 addresses used to bootstrap Active Directory.
  required final pulumi.Input<List<String>> dnsServers,

  /// Domain name of the Active Directory for SQL Server (e.g., mydomain.com).
  required final pulumi.Input<String> domain,

  /// The mode of the Active Directory configuration. Can be MANAGED_ACTIVE_DIRECTORY or CUSTOMER_MANAGED_ACTIVE_DIRECTORY.
  required final pulumi.Input<String> mode,

  /// The organizational unit distinguished name. This is the full hierarchical path to the organizational unit.
  required final pulumi.Input<String> organizationalUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminCredentialSecretName': adminCredentialSecretName,
      'dnsServers': dnsServers,
      'domain': domain,
      'mode': mode,
      'organizationalUnit': organizationalUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminCredentialSecretName: pulumi.decodeInput(
        map['adminCredentialSecretName'],
        pulumi.decodeString,
      ),
      dnsServers: pulumi.decodeInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      organizationalUnit: pulumi.decodeInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
