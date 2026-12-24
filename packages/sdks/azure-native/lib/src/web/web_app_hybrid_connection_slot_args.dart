// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_hybrid_connection_slot_args_doc}
/// The set of arguments for WebAppHybridConnectionSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_hybrid_connection_slot_args_doc}
class const WebAppHybridConnectionSlotArgs({
  /// The hostname of the endpoint.
  final pulumi.Input<String?>? hostname,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// The name of the web app.
  required final pulumi.Input<String> name,

  /// The namespace for this hybrid connection.
  required final pulumi.Input<String> namespaceName,

  /// The port of the endpoint.
  final pulumi.Input<int?>? port,

  /// The ARM URI to the Service Bus relay.
  final pulumi.Input<String?>? relayArmUri,

  /// The name of the Service Bus relay.
  final pulumi.Input<String?>? relayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service Bus key which has Send permissions. This is used to authenticate to Service Bus.
  final pulumi.Input<String?>? sendKeyName,

  /// The value of the Service Bus key. This is used to authenticate to Service Bus. In ARM this key will not be returned
  /// normally, use the POST /listKeys API instead.
  final pulumi.Input<String?>? sendKeyValue,

  /// The name of the Service Bus namespace.
  final pulumi.Input<String?>? serviceBusNamespace,

  /// The suffix for the service bus endpoint. By default this is .servicebus.windows.net
  final pulumi.Input<String?>? serviceBusSuffix,

  /// The name of the slot for the web app.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': ?hostname,
      'kind': ?kind,
      'name': name,
      'namespaceName': namespaceName,
      'port': ?port,
      'relayArmUri': ?relayArmUri,
      'relayName': ?relayName,
      'resourceGroupName': resourceGroupName,
      'sendKeyName': ?sendKeyName,
      'sendKeyValue': ?sendKeyValue,
      'serviceBusNamespace': ?serviceBusNamespace,
      'serviceBusSuffix': ?serviceBusSuffix,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      relayArmUri: pulumi.decodeOptionalInput(
        map['relayArmUri'],
        pulumi.decodeString,
      ),
      relayName: pulumi.decodeOptionalInput(
        map['relayName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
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
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
