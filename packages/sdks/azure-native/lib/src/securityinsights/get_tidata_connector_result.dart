// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'tidata_connector_data_types_response.dart';

/// Result data returned by getTIDataConnector.
class const GetTIDataConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The available data types for the connector.
  final TIDataConnectorDataTypesResponse? dataTypes,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The kind of the data connector
  /// Expected value is 'ThreatIntelligence'.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tenant id to connect to, and get the data from.
  final String? tenantId,

  /// The lookback period for the feed to be imported.
  final String? tipLookbackPeriod,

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
      'systemData': ?systemData?.toMap(),
      'tenantId': ?tenantId,
      'tipLookbackPeriod': ?tipLookbackPeriod,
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
        TIDataConnectorDataTypesResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      tipLookbackPeriod: pulumi.decodeOptional(
        map['tipLookbackPeriod'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
