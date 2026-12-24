// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'premium_mdti_data_connector_data_types.dart';

/// {@template pulumi_securityinsights_premium_microsoft_defender_for_threat_intelligence_args_doc}
/// The set of arguments for PremiumMicrosoftDefenderForThreatIntelligence.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_premium_microsoft_defender_for_threat_intelligence_args_doc}
class const PremiumMicrosoftDefenderForThreatIntelligenceArgs({
  /// Connector ID
  final pulumi.Input<String?>? dataConnectorId,

  /// The available data types for the connector.
  required final pulumi.Input<PremiumMdtiDataConnectorDataTypes> dataTypes,

  /// The kind of the data connector
  /// Expected value is 'PremiumMicrosoftDefenderForThreatIntelligence'.
  required final pulumi.Input<String> kind,

  /// The lookback period for the feed to be imported. The date-time to begin importing the feed from, for example: 2024-01-01T00:00:00.000Z.
  required final pulumi.Input<String> lookbackPeriod,

  /// The flag to indicate whether the tenant has the premium SKU required to access this connector.
  final pulumi.Input<bool?>? requiredSKUsPresent,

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
            PremiumMdtiDataConnectorDataTypes,
            Map<String, dynamic>
          >(dataTypes, (value) => value.toMap()),
      'kind': kind,
      'lookbackPeriod': lookbackPeriod,
      'requiredSKUsPresent': ?requiredSKUsPresent,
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
        PremiumMdtiDataConnectorDataTypes.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      lookbackPeriod: pulumi.decodeInput(
        map['lookbackPeriod'],
        pulumi.decodeString,
      ),
      requiredSKUsPresent: pulumi.decodeOptionalInput(
        map['requiredSKUsPresent'],
        pulumi.decodeBool,
      ),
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
