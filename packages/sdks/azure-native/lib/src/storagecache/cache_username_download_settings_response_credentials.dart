// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// When present, these are the credentials for the secure LDAP connection.
class const CacheUsernameDownloadSettingsResponseCredentials({
  /// The Bind Distinguished Name identity to be used in the secure LDAP connection. This value is stored encrypted and not returned on response.
  final pulumi.Input<String?>? bindDn,

  /// The Bind password to be used in the secure LDAP connection. This value is stored encrypted and not returned on response.
  final pulumi.Input<String?>? bindPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bindDn': ?bindDn, 'bindPassword': ?bindPassword};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindDn: pulumi.decodeOptionalInput(map['bindDn'], pulumi.decodeString),
      bindPassword: pulumi.decodeOptionalInput(
        map['bindPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
