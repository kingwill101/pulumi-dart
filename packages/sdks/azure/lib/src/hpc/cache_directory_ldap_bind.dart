// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CacheDirectoryLdapBind({
  /// The Bind Distinguished Name (DN) identity to be used in the secure LDAP connection.
  required final pulumi.Input<String> dn,

  /// The Bind password to be used in the secure LDAP connection.
  required final pulumi.Input<String> password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dn': dn, 'password': password};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dn: pulumi.decodeInput(map['dn'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
    );
  }
}
