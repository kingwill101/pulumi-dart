// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_info_base_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnector.
class const GetConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Connector Info Base
  final ConnectorInfoBaseResponse? connectorBasicInfo,

  /// Connector Service type info base properties.
  final dynamic connectorServiceTypeInfo,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The connection information consumed by applications.
  final dynamic partnerConnectorInfo,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectorBasicInfo': ?connectorBasicInfo?.toMap(),
      'connectorServiceTypeInfo': ?connectorServiceTypeInfo,
      'id': ?id,
      'name': ?name,
      'partnerConnectorInfo': ?partnerConnectorInfo,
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
      connectorBasicInfo: pulumi.decodeNullableObject(
        map['connectorBasicInfo'],
        ConnectorInfoBaseResponse.fromMap,
      ),
      connectorServiceTypeInfo: pulumi.decodeOptional(
        map['connectorServiceTypeInfo'],
        (value) => value,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnerConnectorInfo: pulumi.decodeOptional(
        map['partnerConnectorInfo'],
        (value) => value,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
