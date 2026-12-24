// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ccp_response_config_response.dart';
import 'dcrconfiguration_response.dart';
import 'rest_api_poller_request_config_response.dart';
import 'rest_api_poller_request_paging_config_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRestApiPollerDataConnector.
class const GetRestApiPollerDataConnectorResult({
  /// The add on attributes. The key name will become attribute name (a column) and the value will become the attribute value in the payload.
  final Map<String, String>? addOnAttributes,

  /// The a authentication model.
  final dynamic auth,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The connector definition name (the dataConnectorDefinition resource id).
  final String? connectorDefinitionName,

  /// The Log Analytics table destination.
  final String? dataType,

  /// The DCR related properties.
  final DCRConfigurationResponse? dcrConfig,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Indicates whether the connector is active or not.
  final bool? isActive,

  /// The kind of the data connector
  /// Expected value is 'RestApiPoller'.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// The paging configuration.
  final RestApiPollerRequestPagingConfigResponse? paging,

  /// The request configuration.
  final RestApiPollerRequestConfigResponse? request,

  /// The response configuration.
  final CcpResponseConfigResponse? response,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addOnAttributes': ?addOnAttributes,
      'auth': ?auth,
      'azureApiVersion': ?azureApiVersion,
      'connectorDefinitionName': ?connectorDefinitionName,
      'dataType': ?dataType,
      'dcrConfig': ?dcrConfig?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'isActive': ?isActive,
      'kind': ?kind,
      'name': ?name,
      'paging': ?paging?.toMap(),
      'request': ?request?.toMap(),
      'response': ?response?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addOnAttributes: pulumi.decodeOptional(
        map['addOnAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      auth: pulumi.decodeOptional(map['auth'], (value) => value),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectorDefinitionName: pulumi.decodeOptional(
        map['connectorDefinitionName'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptional(map['dataType'], pulumi.decodeString),
      dcrConfig: pulumi.decodeNullableObject(
        map['dcrConfig'],
        DCRConfigurationResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isActive: pulumi.decodeOptional(map['isActive'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      paging: pulumi.decodeNullableObject(
        map['paging'],
        RestApiPollerRequestPagingConfigResponse.fromMap,
      ),
      request: pulumi.decodeNullableObject(
        map['request'],
        RestApiPollerRequestConfigResponse.fromMap,
      ),
      response: pulumi.decodeNullableObject(
        map['response'],
        CcpResponseConfigResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
