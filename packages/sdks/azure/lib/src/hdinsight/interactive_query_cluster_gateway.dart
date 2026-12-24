// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterGateway({
  /// The password used for the Ambari Portal.
  ///
  /// &gt; **Note:** This password must be different from the one used for the `headNode`, `workerNode` and `zookeeperNode` roles.
  required final pulumi.Input<String> password,

  /// The username used for the Ambari Portal. Changing this forces a new resource to be created.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'password': password, 'username': username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
