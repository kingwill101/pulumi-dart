// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountActiveDirectory({
  /// If enabled, AES encryption will be enabled for SMB communication. Defaults to `false`.
  final pulumi.Input<bool?>? aesEncryptionEnabled,

  /// A list of DNS server IP addresses for the Active Directory domain. Only allows `IPv4` address.
  required final pulumi.Input<List<String>> dnsServers,

  /// The name of the Active Directory domain.
  required final pulumi.Input<String> domain,

  /// Name of the active directory machine.
  final pulumi.Input<String?>? kerberosAdName,

  /// kdc server IP addresses for the active directory machine.
  ///
  /// &gt; **Note:** If you plan on using **Kerberos** volumes, both `adName` and `kdcIp` are required in order to create the volume.
  final pulumi.Input<String?>? kerberosKdcIp,

  /// Specifies whether or not the LDAP traffic needs to be secured via TLS. Defaults to `false`.
  final pulumi.Input<bool?>? ldapOverTlsEnabled,

  /// Specifies whether or not the LDAP traffic needs to be signed. Defaults to `false`.
  final pulumi.Input<bool?>? ldapSigningEnabled,

  /// If enabled, NFS client local users can also (in addition to LDAP users) access the NFS volumes. Defaults to `false`.
  final pulumi.Input<bool?>? localNfsUsersWithLdapAllowed,

  /// The Organizational Unit (OU) within Active Directory where machines will be created. If blank, defaults to `CN=Computers`.
  final pulumi.Input<String?>? organizationalUnit,

  /// The password associated with the `username`.
  required final pulumi.Input<String> password,

  /// When LDAP over SSL/TLS is enabled, the LDAP client is required to have a *base64 encoded Active Directory Certificate Service's self-signed root CA certificate*, this optional parameter is used only for dual protocol with LDAP user-mapping volumes. Required if `ldapOverTlsEnabled` is set to `true`.
  final pulumi.Input<String?>? serverRootCaCertificate,

  /// The Active Directory site the service will limit Domain Controller discovery to. If blank, defaults to `Default-First-Site-Name`.
  final pulumi.Input<String?>? siteName,

  /// The NetBIOS name which should be used for the NetApp SMB Server, which will be registered as a computer account in the AD and used to mount volumes.
  required final pulumi.Input<String> smbServerName,

  /// The Username of Active Directory Domain Administrator.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aesEncryptionEnabled': ?aesEncryptionEnabled,
      'dnsServers': dnsServers,
      'domain': domain,
      'kerberosAdName': ?kerberosAdName,
      'kerberosKdcIp': ?kerberosKdcIp,
      'ldapOverTlsEnabled': ?ldapOverTlsEnabled,
      'ldapSigningEnabled': ?ldapSigningEnabled,
      'localNfsUsersWithLdapAllowed': ?localNfsUsersWithLdapAllowed,
      'organizationalUnit': ?organizationalUnit,
      'password': password,
      'serverRootCaCertificate': ?serverRootCaCertificate,
      'siteName': ?siteName,
      'smbServerName': smbServerName,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aesEncryptionEnabled: pulumi.decodeOptionalInput(
        map['aesEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      dnsServers: pulumi.decodeInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      kerberosAdName: pulumi.decodeOptionalInput(
        map['kerberosAdName'],
        pulumi.decodeString,
      ),
      kerberosKdcIp: pulumi.decodeOptionalInput(
        map['kerberosKdcIp'],
        pulumi.decodeString,
      ),
      ldapOverTlsEnabled: pulumi.decodeOptionalInput(
        map['ldapOverTlsEnabled'],
        pulumi.decodeBool,
      ),
      ldapSigningEnabled: pulumi.decodeOptionalInput(
        map['ldapSigningEnabled'],
        pulumi.decodeBool,
      ),
      localNfsUsersWithLdapAllowed: pulumi.decodeOptionalInput(
        map['localNfsUsersWithLdapAllowed'],
        pulumi.decodeBool,
      ),
      organizationalUnit: pulumi.decodeOptionalInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      serverRootCaCertificate: pulumi.decodeOptionalInput(
        map['serverRootCaCertificate'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeOptionalInput(
        map['siteName'],
        pulumi.decodeString,
      ),
      smbServerName: pulumi.decodeInput(
        map['smbServerName'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
