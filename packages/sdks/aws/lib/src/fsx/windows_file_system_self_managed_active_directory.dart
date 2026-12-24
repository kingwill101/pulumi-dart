// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFileSystemSelfManagedActiveDirectory({
  /// List of up to two IP addresses of DNS servers or domain controllers in the self-managed AD directory. The IP addresses need to be either in the same VPC CIDR range as the file system or in the private IP version 4 (IPv4) address ranges as specified in [RFC 1918](https://tools.ietf.org/html/rfc1918).
  required final pulumi.Input<List<String>> dnsIps,

  /// ARN for the AWS Secrets Manager secret that contains the credentials for the service account on your self-managed AD domain. Conflicts with `username` and `password`.
  final pulumi.Input<String?>? domainJoinServiceAccountSecret,

  /// Fully qualified domain name of the self-managed AD directory. For example, `corp.example.com`.
  required final pulumi.Input<String> domainName,

  /// Name of the domain group whose members are granted administrative privileges for the file system. Administrative privileges include taking ownership of files and folders, and setting audit controls (audit ACLs) on files and folders. The group that you specify must already exist in your domain. Defaults to `Domain Admins`.
  final pulumi.Input<String?>? fileSystemAdministratorsGroup,

  /// Fully qualified distinguished name of the organizational unit within your self-managed AD directory that the Windows File Server instance will join. For example, `OU=FSx,DC=yourdomain,DC=corp,DC=com`. Only accepts OU as the direct parent of the file system. If none is provided, the FSx file system is created in the default location of your self-managed AD directory. To learn more, see [RFC 2253](https://tools.ietf.org/html/rfc2253).
  final pulumi.Input<String?>? organizationalUnitDistinguishedName,

  /// Password for the service account on your self-managed AD domain that Amazon FSx will use to join to your AD domain. Conflicts with `domainJoinServiceAccountSecret` and `passwordWo`.
  final pulumi.Input<String?>? password,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Password for the service account on your self-managed AD domain that Amazon FSx will use to join to your AD domain. This argument is not persisted to state. Conflicts with `domainJoinServiceAccountSecret` and `password`. If set, requires `passwordWoVersion` to be set.
  final pulumi.Input<String?>? passwordWo,

  /// Required when `passwordWo` is set. Changing this value triggers an update to `passwordWo`.
  final pulumi.Input<int?>? passwordWoVersion,

  /// User name for the service account on your self-managed AD domain that Amazon FSx will use to join to your AD domain. Conflicts with `domainJoinServiceAccountSecret`.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsIps': dnsIps,
      'domainJoinServiceAccountSecret': ?domainJoinServiceAccountSecret,
      'domainName': domainName,
      'fileSystemAdministratorsGroup': ?fileSystemAdministratorsGroup,
      'organizationalUnitDistinguishedName':
          ?organizationalUnitDistinguishedName,
      'password': ?password,
      'passwordWo': ?passwordWo,
      'passwordWoVersion': ?passwordWoVersion,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsIps: pulumi.decodeInput(
        map['dnsIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domainJoinServiceAccountSecret: pulumi.decodeOptionalInput(
        map['domainJoinServiceAccountSecret'],
        pulumi.decodeString,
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
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordWo: pulumi.decodeOptionalInput(
        map['passwordWo'],
        pulumi.decodeString,
      ),
      passwordWoVersion: pulumi.decodeOptionalInput(
        map['passwordWoVersion'],
        pulumi.decodeInt,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
