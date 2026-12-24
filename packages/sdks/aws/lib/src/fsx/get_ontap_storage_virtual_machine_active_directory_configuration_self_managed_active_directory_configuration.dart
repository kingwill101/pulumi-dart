// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOntapStorageVirtualMachineActiveDirectoryConfigurationSelfManagedActiveDirectoryConfiguration({
  /// List of up to three IP addresses of DNS servers or domain controllers in the self-managed AD directory.
  required final pulumi.Input<List<String>> dnsIps,

  /// Fully qualified domain name of the self-managed AD directory.
  required final pulumi.Input<String> domainName,

  /// Name of the domain group whose members have administrative privileges for the FSx file system.
  required final pulumi.Input<String> fileSystemAdministratorsGroup,

  /// Fully qualified distinguished name of the organizational unit within the self-managed AD directory to which the SVM is joined.
  required final pulumi.Input<String> organizationalUnitDistinguishedName,

  /// User name for the service account on your self-managed AD domain that FSx uses to join to your AD domain.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsIps': dnsIps,
      'domainName': domainName,
      'fileSystemAdministratorsGroup': fileSystemAdministratorsGroup,
      'organizationalUnitDistinguishedName':
          organizationalUnitDistinguishedName,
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
      fileSystemAdministratorsGroup: pulumi.decodeInput(
        map['fileSystemAdministratorsGroup'],
        pulumi.decodeString,
      ),
      organizationalUnitDistinguishedName: pulumi.decodeInput(
        map['organizationalUnitDistinguishedName'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
