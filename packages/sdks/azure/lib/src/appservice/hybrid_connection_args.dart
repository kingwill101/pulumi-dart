// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_hybrid_connection_hybrid_connection_args_doc}
/// The set of arguments for HybridConnection.
/// {@endtemplate}
/// {@macro pulumi_appservice_hybrid_connection_hybrid_connection_args_doc}
class const HybridConnectionArgs({
  /// Specifies the name of the App Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appServiceName,

  /// The hostname of the endpoint.
  required final pulumi.Input<String> hostname,

  /// The port of the endpoint.
  required final pulumi.Input<int> port,

  /// The ID of the Service Bus Relay. Changing this forces a new resource to be created.
  required final pulumi.Input<String> relayId,

  /// The name of the resource group in which to create the App Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service Bus key which has Send permissions. Defaults to `RootManageSharedAccessKey`.
  final pulumi.Input<String?>? sendKeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceName': appServiceName,
      'hostname': hostname,
      'port': port,
      'relayId': relayId,
      'resourceGroupName': resourceGroupName,
      'sendKeyName': ?sendKeyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceName: pulumi.decodeInput(
        map['appServiceName'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      relayId: pulumi.decodeInput(map['relayId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sendKeyName: pulumi.decodeOptionalInput(
        map['sendKeyName'],
        pulumi.decodeString,
      ),
    );
  }
}
