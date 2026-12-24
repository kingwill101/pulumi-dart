// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tidata_connector_data_types.dart';

/// {@template pulumi_securityinsights_tidata_connector_args_doc}
/// The set of arguments for TIDataConnector.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_tidata_connector_args_doc}
class const TIDataConnectorArgs({
  /// Connector ID
  final pulumi.Input<String?>? dataConnectorId,

  /// The available data types for the connector.
  required final pulumi.Input<TIDataConnectorDataTypes> dataTypes,

  /// The kind of the data connector
  /// Expected value is 'ThreatIntelligence'.
  required final pulumi.Input<String> kind,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The tenant id to connect to, and get the data from.
  required final pulumi.Input<String> tenantId,

  /// The lookback period for the feed to be imported.
  final pulumi.Input<String?>? tipLookbackPeriod,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataConnectorId': ?dataConnectorId,
      'dataTypes':
          pulumi.Input.mapInputValue<
            TIDataConnectorDataTypes,
            Map<String, dynamic>
          >(dataTypes, (value) => value.toMap()),
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'tenantId': tenantId,
      'tipLookbackPeriod': ?tipLookbackPeriod,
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
        TIDataConnectorDataTypes.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      tipLookbackPeriod: pulumi.decodeOptionalInput(
        map['tipLookbackPeriod'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
