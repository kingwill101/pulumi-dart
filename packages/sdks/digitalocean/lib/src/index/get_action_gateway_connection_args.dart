// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_action_gateway_connection_get_action_gateway_connection_args_doc}
/// Arguments for getActionGatewayConnection.
/// {@endtemplate}
/// {@macro pulumi_index_get_action_gateway_connection_get_action_gateway_connection_args_doc}
class const GetActionGatewayConnectionArgs({
  /// The ID of the connection.
  final pulumi.Input<String?>? id,

  /// and `userId` - (Optional) The slug of the connection's tool provider and the actor ID it acts for. Both must be set, and `userId` must match exactly.
  final pulumi.Input<String?>? toolProvider,

  /// The actor ID the connection acts for.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'toolProvider': ?toolProvider,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      toolProvider: pulumi.decodeOptionalInput(
        map['toolProvider'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
