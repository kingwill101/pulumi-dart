// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alerts_data_type_of_data_connector_response.dart';
import 'system_data_response.dart';

/// Result data returned by getASCDataConnector.
class const GetASCDataConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The available data types for the connector.
  final AlertsDataTypeOfDataConnectorResponse? dataTypes,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The kind of the data connector
  /// Expected value is 'AzureSecurityCenter'.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// The subscription id to connect to, and get the data from.
  final String? subscriptionId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataTypes': ?dataTypes?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'subscriptionId': ?subscriptionId,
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
      dataTypes: pulumi.decodeNullableObject(
        map['dataTypes'],
        AlertsDataTypeOfDataConnectorResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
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
