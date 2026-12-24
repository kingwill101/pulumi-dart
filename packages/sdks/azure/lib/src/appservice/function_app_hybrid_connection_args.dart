// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_function_app_hybrid_connection_function_app_hybrid_connection_args_doc}
/// The set of arguments for FunctionAppHybridConnection.
/// {@endtemplate}
/// {@macro pulumi_appservice_function_app_hybrid_connection_function_app_hybrid_connection_args_doc}
class const FunctionAppHybridConnectionArgs({
  /// The ID of the Function App for this Hybrid Connection. Changing this forces a new resource to be created.
  required final pulumi.Input<String> functionAppId,

  /// The hostname of the endpoint.
  required final pulumi.Input<String> hostname,

  /// The port to use for the endpoint
  required final pulumi.Input<int> port,

  /// The ID of the Relay Hybrid Connection to use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> relayId,

  /// The name of the Relay key with `Send` permission to use. Defaults to `RootManageSharedAccessKey`
  final pulumi.Input<String?>? sendKeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionAppId': functionAppId,
      'hostname': hostname,
      'port': port,
      'relayId': relayId,
      'sendKeyName': ?sendKeyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionAppId: pulumi.decodeInput(
        map['functionAppId'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      relayId: pulumi.decodeInput(map['relayId'], pulumi.decodeString),
      sendKeyName: pulumi.decodeOptionalInput(
        map['sendKeyName'],
        pulumi.decodeString,
      ),
    );
  }
}
