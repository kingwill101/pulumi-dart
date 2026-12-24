// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayRoutingRule({
  /// The ID of the associated Backend Address Pool.
  final pulumi.Input<String?>? backendAddressPoolId,

  /// The Name of the Backend Address Pool which should be used for this Routing Rule.
  required final pulumi.Input<String> backendAddressPoolName,

  /// The ID of the associated Backend Settings.
  final pulumi.Input<String?>? backendId,

  /// The Name of the Backend Settings which should be used for this Routing Rule.
  required final pulumi.Input<String> backendName,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The ID of the associated Listener.
  final pulumi.Input<String?>? listenerId,

  /// The Name of the Listener which should be used for this Routing Rule.
  required final pulumi.Input<String> listenerName,

  /// The Name of this Routing Rule.
  required final pulumi.Input<String> name,

  /// The routing rule priority, indicating the order in which rules are evaluated. Possible values range between `1` and `20000`, with `1` being the highest priority and `20000` being the lowest priority.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPoolId': ?backendAddressPoolId,
      'backendAddressPoolName': backendAddressPoolName,
      'backendId': ?backendId,
      'backendName': backendName,
      'id': ?id,
      'listenerId': ?listenerId,
      'listenerName': listenerName,
      'name': name,
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPoolId: pulumi.decodeOptionalInput(
        map['backendAddressPoolId'],
        pulumi.decodeString,
      ),
      backendAddressPoolName: pulumi.decodeInput(
        map['backendAddressPoolName'],
        pulumi.decodeString,
      ),
      backendId: pulumi.decodeOptionalInput(
        map['backendId'],
        pulumi.decodeString,
      ),
      backendName: pulumi.decodeInput(map['backendName'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      listenerId: pulumi.decodeOptionalInput(
        map['listenerId'],
        pulumi.decodeString,
      ),
      listenerName: pulumi.decodeInput(
        map['listenerName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
