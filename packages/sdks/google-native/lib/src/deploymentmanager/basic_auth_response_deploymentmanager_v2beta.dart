// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Basic Auth used as a credential.
class const BasicAuthResponseDeploymentmanagerV2beta({
  required final pulumi.Input<String> password,
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'password': password, 'user': user};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
