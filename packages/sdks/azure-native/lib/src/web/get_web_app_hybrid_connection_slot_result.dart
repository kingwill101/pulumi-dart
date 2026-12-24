// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWebAppHybridConnectionSlot.
class const GetWebAppHybridConnectionSlotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The hostname of the endpoint.
  final String? hostname,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// The port of the endpoint.
  final int? port,

  /// The ARM URI to the Service Bus relay.
  final String? relayArmUri,

  /// The name of the Service Bus relay.
  final String? relayName,

  /// The name of the Service Bus key which has Send permissions. This is used to authenticate to Service Bus.
  final String? sendKeyName,

  /// The value of the Service Bus key. This is used to authenticate to Service Bus. In ARM this key will not be returned
  /// normally, use the POST /listKeys API instead.
  final String? sendKeyValue,

  /// The name of the Service Bus namespace.
  final String? serviceBusNamespace,

  /// The suffix for the service bus endpoint. By default this is .servicebus.windows.net
  final String? serviceBusSuffix,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'hostname': ?hostname,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'port': ?port,
      'relayArmUri': ?relayArmUri,
      'relayName': ?relayName,
      'sendKeyName': ?sendKeyName,
      'sendKeyValue': ?sendKeyValue,
      'serviceBusNamespace': ?serviceBusNamespace,
      'serviceBusSuffix': ?serviceBusSuffix,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      relayArmUri: pulumi.decodeOptional(
        map['relayArmUri'],
        pulumi.decodeString,
      ),
      relayName: pulumi.decodeOptional(map['relayName'], pulumi.decodeString),
      sendKeyName: pulumi.decodeOptional(
        map['sendKeyName'],
        pulumi.decodeString,
      ),
      sendKeyValue: pulumi.decodeOptional(
        map['sendKeyValue'],
        pulumi.decodeString,
      ),
      serviceBusNamespace: pulumi.decodeOptional(
        map['serviceBusNamespace'],
        pulumi.decodeString,
      ),
      serviceBusSuffix: pulumi.decodeOptional(
        map['serviceBusSuffix'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
