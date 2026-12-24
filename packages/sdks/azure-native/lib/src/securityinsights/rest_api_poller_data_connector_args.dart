// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ccp_response_config.dart';
import 'dcrconfiguration.dart';
import 'rest_api_poller_request_config.dart';
import 'rest_api_poller_request_paging_config.dart';

/// {@template pulumi_securityinsights_rest_api_poller_data_connector_args_doc}
/// The set of arguments for RestApiPollerDataConnector.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_rest_api_poller_data_connector_args_doc}
class const RestApiPollerDataConnectorArgs({
  /// The add on attributes. The key name will become attribute name (a column) and the value will become the attribute value in the payload.
  final pulumi.Input<Map<String, String>?>? addOnAttributes,

  /// The a authentication model.
  required final pulumi.Input<dynamic> auth,

  /// The connector definition name (the dataConnectorDefinition resource id).
  required final pulumi.Input<String> connectorDefinitionName,

  /// Connector ID
  final pulumi.Input<String?>? dataConnectorId,

  /// The Log Analytics table destination.
  final pulumi.Input<String?>? dataType,

  /// The DCR related properties.
  final pulumi.Input<DCRConfiguration?>? dcrConfig,

  /// Indicates whether the connector is active or not.
  final pulumi.Input<bool?>? isActive,

  /// The kind of the data connector
  /// Expected value is 'RestApiPoller'.
  required final pulumi.Input<String> kind,

  /// The paging configuration.
  final pulumi.Input<RestApiPollerRequestPagingConfig?>? paging,

  /// The request configuration.
  required final pulumi.Input<RestApiPollerRequestConfig> request,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The response configuration.
  final pulumi.Input<CcpResponseConfig?>? response,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addOnAttributes': ?addOnAttributes,
      'auth': auth,
      'connectorDefinitionName': connectorDefinitionName,
      'dataConnectorId': ?dataConnectorId,
      'dataType': ?dataType,
      'dcrConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DCRConfiguration,
            Map<String, dynamic>
          >(dcrConfig, (value) => value.toMap()),
      'isActive': ?isActive,
      'kind': kind,
      'paging':
          ?pulumi.Input.mapOptionalInputValue<
            RestApiPollerRequestPagingConfig,
            Map<String, dynamic>
          >(paging, (value) => value.toMap()),
      'request':
          pulumi.Input.mapInputValue<
            RestApiPollerRequestConfig,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'response':
          ?pulumi.Input.mapOptionalInputValue<
            CcpResponseConfig,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addOnAttributes: pulumi.decodeOptionalInput(
        map['addOnAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      auth: pulumi.decodeInput(map['auth'], (value) => value),
      connectorDefinitionName: pulumi.decodeInput(
        map['connectorDefinitionName'],
        pulumi.decodeString,
      ),
      dataConnectorId: pulumi.decodeOptionalInput(
        map['dataConnectorId'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      dcrConfig: pulumi.decodeOptionalObjectInput(
        map['dcrConfig'],
        DCRConfiguration.fromMap,
      ),
      isActive: pulumi.decodeOptionalInput(map['isActive'], pulumi.decodeBool),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      paging: pulumi.decodeOptionalObjectInput(
        map['paging'],
        RestApiPollerRequestPagingConfig.fromMap,
      ),
      request: pulumi.decodeObjectInput(
        map['request'],
        RestApiPollerRequestConfig.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      response: pulumi.decodeOptionalObjectInput(
        map['response'],
        CcpResponseConfig.fromMap,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
