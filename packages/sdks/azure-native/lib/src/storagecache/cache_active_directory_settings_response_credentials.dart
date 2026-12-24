// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Active Directory admin credentials used to join the HPC Cache to a domain.
class const CacheActiveDirectorySettingsResponseCredentials({
  /// Plain text password of the Active Directory domain administrator. This value is stored encrypted and not returned on response.
  final pulumi.Input<String?>? password,

  /// Username of the Active Directory domain administrator. This value is stored encrypted and not returned on response.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'password': ?password, 'username': username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
