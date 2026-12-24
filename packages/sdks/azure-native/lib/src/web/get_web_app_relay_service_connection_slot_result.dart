// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWebAppRelayServiceConnectionSlot.
class const GetWebAppRelayServiceConnectionSlotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,
  final String? biztalkUri,
  final String? entityConnectionString,
  final String? entityName,
  final String? hostname,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,
  final int? port,
  final String? resourceConnectionString,
  final String? resourceType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'biztalkUri': ?biztalkUri,
      'entityConnectionString': ?entityConnectionString,
      'entityName': ?entityName,
      'hostname': ?hostname,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'port': ?port,
      'resourceConnectionString': ?resourceConnectionString,
      'resourceType': ?resourceType,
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
      biztalkUri: pulumi.decodeOptional(map['biztalkUri'], pulumi.decodeString),
      entityConnectionString: pulumi.decodeOptional(
        map['entityConnectionString'],
        pulumi.decodeString,
      ),
      entityName: pulumi.decodeOptional(map['entityName'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      resourceConnectionString: pulumi.decodeOptional(
        map['resourceConnectionString'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptional(
        map['resourceType'],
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
