// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalAdminClusterSecurityConfigAuthorizationAdminUser({
  /// The name of the user, e.g. `my-gcp-id@gmail.com`.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'username': username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
