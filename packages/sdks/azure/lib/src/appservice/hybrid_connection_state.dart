// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HybridConnection resources.
class const HybridConnectionState({
  /// Specifies the name of the App Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appServiceName,

  /// The hostname of the endpoint.
  final pulumi.Input<String?>? hostname,

  /// The name of the Relay Namespace.
  final pulumi.Input<String?>? namespaceName,

  /// The port of the endpoint.
  final pulumi.Input<int?>? port,

  /// The ID of the Service Bus Relay. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? relayId,
  final pulumi.Input<String?>? relayName,

  /// The name of the resource group in which to create the App Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The name of the Service Bus key which has Send permissions. Defaults to `RootManageSharedAccessKey`.
  final pulumi.Input<String?>? sendKeyName,

  /// The value of the Service Bus Primary Access key.
  final pulumi.Input<String?>? sendKeyValue,

  /// The name of the Service Bus namespace.
  final pulumi.Input<String?>? serviceBusNamespace,

  /// The suffix for the service bus endpoint.
  final pulumi.Input<String?>? serviceBusSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceName': ?appServiceName,
      'hostname': ?hostname,
      'namespaceName': ?namespaceName,
      'port': ?port,
      'relayId': ?relayId,
      'relayName': ?relayName,
      'resourceGroupName': ?resourceGroupName,
      'sendKeyName': ?sendKeyName,
      'sendKeyValue': ?sendKeyValue,
      'serviceBusNamespace': ?serviceBusNamespace,
      'serviceBusSuffix': ?serviceBusSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceName: pulumi.decodeOptionalInput(
        map['appServiceName'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      relayId: pulumi.decodeOptionalInput(map['relayId'], pulumi.decodeString),
      relayName: pulumi.decodeOptionalInput(
        map['relayName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sendKeyName: pulumi.decodeOptionalInput(
        map['sendKeyName'],
        pulumi.decodeString,
      ),
      sendKeyValue: pulumi.decodeOptionalInput(
        map['sendKeyValue'],
        pulumi.decodeString,
      ),
      serviceBusNamespace: pulumi.decodeOptionalInput(
        map['serviceBusNamespace'],
        pulumi.decodeString,
      ),
      serviceBusSuffix: pulumi.decodeOptionalInput(
        map['serviceBusSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}
