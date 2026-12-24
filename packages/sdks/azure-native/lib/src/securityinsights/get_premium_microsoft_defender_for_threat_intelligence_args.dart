// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_premium_microsoft_defender_for_threat_intelligence_args_doc}
/// Arguments for getPremiumMicrosoftDefenderForThreatIntelligence.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_premium_microsoft_defender_for_threat_intelligence_args_doc}
class const GetPremiumMicrosoftDefenderForThreatIntelligenceArgs({
  /// Connector ID
  required final pulumi.Input<String> dataConnectorId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataConnectorId': dataConnectorId,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataConnectorId: pulumi.decodeInput(
        map['dataConnectorId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
