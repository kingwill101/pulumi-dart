// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CacheDirectoryActiveDirectory({
  /// The NetBIOS name to assign to the HPC Cache when it joins the Active Directory domain as a server.
  required final pulumi.Input<String> cacheNetbiosName,

  /// The primary DNS IP address used to resolve the Active Directory domain controller's FQDN.
  required final pulumi.Input<String> dnsPrimaryIp,

  /// The secondary DNS IP address used to resolve the Active Directory domain controller's FQDN.
  final pulumi.Input<String?>? dnsSecondaryIp,

  /// The fully qualified domain name of the Active Directory domain controller.
  required final pulumi.Input<String> domainName,

  /// The Active Directory domain's NetBIOS name.
  required final pulumi.Input<String> domainNetbiosName,

  /// The password of the Active Directory domain administrator.
  required final pulumi.Input<String> password,

  /// The username of the Active Directory domain administrator.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNetbiosName': cacheNetbiosName,
      'dnsPrimaryIp': dnsPrimaryIp,
      'dnsSecondaryIp': ?dnsSecondaryIp,
      'domainName': domainName,
      'domainNetbiosName': domainNetbiosName,
      'password': password,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNetbiosName: pulumi.decodeInput(
        map['cacheNetbiosName'],
        pulumi.decodeString,
      ),
      dnsPrimaryIp: pulumi.decodeInput(
        map['dnsPrimaryIp'],
        pulumi.decodeString,
      ),
      dnsSecondaryIp: pulumi.decodeOptionalInput(
        map['dnsSecondaryIp'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainNetbiosName: pulumi.decodeInput(
        map['domainNetbiosName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
