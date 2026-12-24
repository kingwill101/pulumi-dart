// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayRoutingRule({
  /// The ID of the associated Backend Address Pool.
  required final pulumi.Input<String> backendAddressPoolId,

  /// The Name of the Backend Address Pool which is used for this Routing Rule.
  required final pulumi.Input<String> backendAddressPoolName,

  /// The ID of the associated Backend Settings.
  required final pulumi.Input<String> backendId,

  /// The Name of the Backend Settings which is used for this Routing Rule.
  required final pulumi.Input<String> backendName,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The ID of the associated Listener.
  required final pulumi.Input<String> listenerId,

  /// The Name of the Listener which is used for this Routing Rule.
  required final pulumi.Input<String> listenerName,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The Priority of this Routing Rule.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolId': backendAddressPoolId,
      'backendAddressPoolName': backendAddressPoolName,
      'backendId': backendId,
      'backendName': backendName,
      'id': id,
      'listenerId': listenerId,
      'listenerName': listenerName,
      'name': name,
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPoolId: pulumi.decodeInput(
        map['backendAddressPoolId'],
        pulumi.decodeString,
      ),
      backendAddressPoolName: pulumi.decodeInput(
        map['backendAddressPoolName'],
        pulumi.decodeString,
      ),
      backendId: pulumi.decodeInput(map['backendId'], pulumi.decodeString),
      backendName: pulumi.decodeInput(map['backendName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      listenerId: pulumi.decodeInput(map['listenerId'], pulumi.decodeString),
      listenerName: pulumi.decodeInput(
        map['listenerName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
