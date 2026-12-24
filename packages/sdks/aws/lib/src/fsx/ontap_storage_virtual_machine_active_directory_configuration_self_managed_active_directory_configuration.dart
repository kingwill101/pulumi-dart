// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OntapStorageVirtualMachineActiveDirectoryConfigurationSelfManagedActiveDirectoryConfiguration({
  /// List of up to three IP addresses of DNS servers or domain controllers in the self-managed AD directory.
  required final pulumi.Input<List<String>> dnsIps,

  /// Fully qualified domain name of the self-managed AD directory. For example, `corp.example.com`.
  required final pulumi.Input<String> domainName,

  /// Name of the domain group whose members are granted administrative privileges for the SVM. The group that you specify must already exist in your domain. Defaults to `Domain Admins`.
  final pulumi.Input<String?>? fileSystemAdministratorsGroup,

  /// Fully qualified distinguished name of the organizational unit within your self-managed AD directory that the Windows File Server instance will join. For example, `OU=FSx,DC=yourdomain,DC=corp,DC=com`. Only accepts OU as the direct parent of the SVM. If none is provided, the SVM is created in the default location of your self-managed AD directory. To learn more, see [RFC 2253](https://tools.ietf.org/html/rfc2253).
  final pulumi.Input<String?>? organizationalUnitDistinguishedName,

  /// Password for the service account on your self-managed AD domain that Amazon FSx will use to join to your AD domain.
  required final pulumi.Input<String> password,

  /// User name for the service account on your self-managed AD domain that Amazon FSx will use to join to your AD domain.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsIps': dnsIps,
      'domainName': domainName,
      'fileSystemAdministratorsGroup': ?fileSystemAdministratorsGroup,
      'organizationalUnitDistinguishedName':
          ?organizationalUnitDistinguishedName,
      'password': password,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsIps: pulumi.decodeInput(
        map['dnsIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      fileSystemAdministratorsGroup: pulumi.decodeOptionalInput(
        map['fileSystemAdministratorsGroup'],
        pulumi.decodeString,
      ),
      organizationalUnitDistinguishedName: pulumi.decodeOptionalInput(
        map['organizationalUnitDistinguishedName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
