// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'office_data_connector_data_types.dart';

/// {@template pulumi_securityinsights_office_data_connector_args_doc}
/// The set of arguments for OfficeDataConnector.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_office_data_connector_args_doc}
class const OfficeDataConnectorArgs({
  /// Connector ID
  final pulumi.Input<String?>? dataConnectorId,

  /// The available data types for the connector.
  required final pulumi.Input<OfficeDataConnectorDataTypes> dataTypes,

  /// The kind of the data connector
  /// Expected value is 'Office365'.
  required final pulumi.Input<String> kind,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The tenant id to connect to, and get the data from.
  required final pulumi.Input<String> tenantId,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataConnectorId': ?dataConnectorId,
      'dataTypes':
          pulumi.Input.mapInputValue<
            OfficeDataConnectorDataTypes,
            Map<String, dynamic>
          >(dataTypes, (value) => value.toMap()),
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'tenantId': tenantId,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataConnectorId: pulumi.decodeOptionalInput(
        map['dataConnectorId'],
        pulumi.decodeString,
      ),
      dataTypes: pulumi.decodeObjectInput(
        map['dataTypes'],
        OfficeDataConnectorDataTypes.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
