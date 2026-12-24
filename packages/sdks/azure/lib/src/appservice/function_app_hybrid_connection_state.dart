// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FunctionAppHybridConnection resources.
class const FunctionAppHybridConnectionState({
  /// The ID of the Function App for this Hybrid Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? functionAppId,

  /// The hostname of the endpoint.
  final pulumi.Input<String?>? hostname,

  /// The name of the Relay Namespace.
  final pulumi.Input<String?>? namespaceName,

  /// The port to use for the endpoint
  final pulumi.Input<int?>? port,

  /// The ID of the Relay Hybrid Connection to use. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? relayId,

  /// The name of the Relay in use.
  final pulumi.Input<String?>? relayName,

  /// The name of the Relay key with `Send` permission to use. Defaults to `RootManageSharedAccessKey`
  final pulumi.Input<String?>? sendKeyName,

  /// The Primary Access Key for the `sendKeyName`
  final pulumi.Input<String?>? sendKeyValue,

  /// The Service Bus Namespace.
  final pulumi.Input<String?>? serviceBusNamespace,

  /// The suffix for the endpoint.
  final pulumi.Input<String?>? serviceBusSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionAppId': ?functionAppId,
      'hostname': ?hostname,
      'namespaceName': ?namespaceName,
      'port': ?port,
      'relayId': ?relayId,
      'relayName': ?relayName,
      'sendKeyName': ?sendKeyName,
      'sendKeyValue': ?sendKeyValue,
      'serviceBusNamespace': ?serviceBusNamespace,
      'serviceBusSuffix': ?serviceBusSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionAppId: pulumi.decodeOptionalInput(
        map['functionAppId'],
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
