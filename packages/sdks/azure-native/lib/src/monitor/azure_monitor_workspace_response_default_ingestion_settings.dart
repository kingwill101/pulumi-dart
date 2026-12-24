// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Data Collection Rule and Endpoint used for ingestion by default.
class const AzureMonitorWorkspaceResponseDefaultIngestionSettings({
  /// The Azure resource Id of the default data collection endpoint for this Azure Monitor Workspace.
  required final pulumi.Input<String> dataCollectionEndpointResourceId,

  /// The Azure resource Id of the default data collection rule for this Azure Monitor Workspace.
  required final pulumi.Input<String> dataCollectionRuleResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionEndpointResourceId': dataCollectionEndpointResourceId,
      'dataCollectionRuleResourceId': dataCollectionRuleResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectionEndpointResourceId: pulumi.decodeInput(
        map['dataCollectionEndpointResourceId'],
        pulumi.decodeString,
      ),
      dataCollectionRuleResourceId: pulumi.decodeInput(
        map['dataCollectionRuleResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
