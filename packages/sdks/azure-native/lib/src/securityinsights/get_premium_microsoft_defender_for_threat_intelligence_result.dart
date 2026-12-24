// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'premium_mdti_data_connector_data_types_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPremiumMicrosoftDefenderForThreatIntelligence.
class const GetPremiumMicrosoftDefenderForThreatIntelligenceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The available data types for the connector.
  final PremiumMdtiDataConnectorDataTypesResponse? dataTypes,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The kind of the data connector
  /// Expected value is 'PremiumMicrosoftDefenderForThreatIntelligence'.
  final String? kind,

  /// The lookback period for the feed to be imported. The date-time to begin importing the feed from, for example: 2024-01-01T00:00:00.000Z.
  final String? lookbackPeriod,

  /// The name of the resource
  final String? name,

  /// The flag to indicate whether the tenant has the premium SKU required to access this connector.
  final bool? requiredSKUsPresent,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tenant id to connect to, and get the data from.
  final String? tenantId,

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
      'lookbackPeriod': ?lookbackPeriod,
      'name': ?name,
      'requiredSKUsPresent': ?requiredSKUsPresent,
      'systemData': ?systemData?.toMap(),
      'tenantId': ?tenantId,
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
        PremiumMdtiDataConnectorDataTypesResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lookbackPeriod: pulumi.decodeOptional(
        map['lookbackPeriod'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requiredSKUsPresent: pulumi.decodeOptional(
        map['requiredSKUsPresent'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
