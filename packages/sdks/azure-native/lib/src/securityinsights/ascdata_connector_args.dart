// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alerts_data_type_of_data_connector.dart';

/// {@template pulumi_securityinsights_ascdata_connector_args_doc}
/// The set of arguments for ASCDataConnector.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_ascdata_connector_args_doc}
class const ASCDataConnectorArgs({
  /// Connector ID
  final pulumi.Input<String?>? dataConnectorId,

  /// The available data types for the connector.
  final pulumi.Input<AlertsDataTypeOfDataConnector?>? dataTypes,

  /// The kind of the data connector
  /// Expected value is 'AzureSecurityCenter'.
  required final pulumi.Input<String> kind,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The subscription id to connect to, and get the data from.
  final pulumi.Input<String?>? subscriptionId,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataConnectorId': ?dataConnectorId,
      'dataTypes':
          ?pulumi.Input.mapOptionalInputValue<
            AlertsDataTypeOfDataConnector,
            Map<String, dynamic>
          >(dataTypes, (value) => value.toMap()),
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataConnectorId: pulumi.decodeOptionalInput(
        map['dataConnectorId'],
        pulumi.decodeString,
      ),
      dataTypes: pulumi.decodeOptionalObjectInput(
        map['dataTypes'],
        AlertsDataTypeOfDataConnector.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
