// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_web_app_hybrid_connection_web_app_hybrid_connection_args_doc}
/// The set of arguments for WebAppHybridConnection.
/// {@endtemplate}
/// {@macro pulumi_appservice_web_app_hybrid_connection_web_app_hybrid_connection_args_doc}
class const WebAppHybridConnectionArgs({
  /// The hostname of the endpoint.
  required final pulumi.Input<String> hostname,

  /// The port to use for the endpoint.
  required final pulumi.Input<int> port,

  /// The ID of the Relay Hybrid Connection to use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> relayId,

  /// The name of the Relay key with `Send` permission to use. Defaults to `RootManageSharedAccessKey`
  final pulumi.Input<String?>? sendKeyName,

  /// The ID of the Web App for this Hybrid Connection. Changing this forces a new resource to be created.
  required final pulumi.Input<String> webAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'port': port,
      'relayId': relayId,
      'sendKeyName': ?sendKeyName,
      'webAppId': webAppId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      relayId: pulumi.decodeInput(map['relayId'], pulumi.decodeString),
      sendKeyName: pulumi.decodeOptionalInput(
        map['sendKeyName'],
        pulumi.decodeString,
      ),
      webAppId: pulumi.decodeInput(map['webAppId'], pulumi.decodeString),
    );
  }
}
