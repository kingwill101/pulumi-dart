// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceDirectoryServicesLdap({
  /// The LDAP domain name in the format of `my-domain.com`.
  required final pulumi.Input<String> domain,

  /// The groups Organizational Unit (OU) is optional. This parameter is a hint
  /// to allow faster lookup in the LDAP namespace. In case that this parameter
  /// is not provided, Filestore instance will query the whole LDAP namespace.
  final pulumi.Input<String?>? groupsOu,

  /// The servers names are used for specifying the LDAP servers names.
  /// The LDAP servers names can come with two formats:
  /// 1. DNS name, for example: `ldap.example1.com`, `ldap.example2.com`.
  /// 2. IP address, for example: `10.0.0.1`, `10.0.0.2`, `10.0.0.3`.
  /// All servers names must be in the same format: either all DNS names or all
  /// IP addresses.
  required final pulumi.Input<List<String>> servers,

  /// The users Organizational Unit (OU) is optional. This parameter is a hint
  /// to allow faster lookup in the LDAP namespace. In case that this parameter
  /// is not provided, Filestore instance will query the whole LDAP namespace.
  final pulumi.Input<String?>? usersOu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'groupsOu': ?groupsOu,
      'servers': servers,
      'usersOu': ?usersOu,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      groupsOu: pulumi.decodeOptionalInput(
        map['groupsOu'],
        pulumi.decodeString,
      ),
      servers: pulumi.decodeInput(
        map['servers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      usersOu: pulumi.decodeOptionalInput(map['usersOu'], pulumi.decodeString),
    );
  }
}
