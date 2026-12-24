// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayFrontendPort({
  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// Custom port which is used for probing the backend servers.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'name': name, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
