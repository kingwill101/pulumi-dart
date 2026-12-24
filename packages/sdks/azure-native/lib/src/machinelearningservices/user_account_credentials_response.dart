// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for user account that gets created on each on the nodes of a compute.
class const UserAccountCredentialsResponse({
  /// Name of the administrator user account which can be used to SSH to nodes.
  required final pulumi.Input<String> adminUserName,

  /// Password of the administrator user account.
  final pulumi.Input<String?>? adminUserPassword,

  /// SSH public key of the administrator user account.
  final pulumi.Input<String?>? adminUserSshPublicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUserName': adminUserName,
      'adminUserPassword': ?adminUserPassword,
      'adminUserSshPublicKey': ?adminUserSshPublicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUserName: pulumi.decodeInput(
        map['adminUserName'],
        pulumi.decodeString,
      ),
      adminUserPassword: pulumi.decodeOptionalInput(
        map['adminUserPassword'],
        pulumi.decodeString,
      ),
      adminUserSshPublicKey: pulumi.decodeOptionalInput(
        map['adminUserSshPublicKey'],
        pulumi.decodeString,
      ),
    );
  }
}
