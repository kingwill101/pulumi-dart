// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterGateway({
  /// Is the Ambari Portal enabled?
  required final pulumi.Input<bool> enabled,

  /// The password used for the Ambari Portal.
  required final pulumi.Input<String> password,

  /// The username used for the Ambari Portal.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'password': password,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
