// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration specific to Salesforce Live Agent.
class const GoogleCloudDialogflowV2beta1HumanAgentHandoffConfigSalesforceLiveAgentConfigResponse({
  /// Live Agent chat button ID.
  required final pulumi.Input<String> buttonId,

  /// Live Agent deployment ID.
  required final pulumi.Input<String> deploymentId,

  /// Domain of the Live Agent endpoint for this agent. You can find the endpoint URL in the `Live Agent settings` page. For example if URL has the form https://d.la4-c2-phx.salesforceliveagent.com/..., you should fill in d.la4-c2-phx.salesforceliveagent.com.
  required final pulumi.Input<String> endpointDomain,

  /// The organization ID of the Salesforce account.
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buttonId': buttonId,
      'deploymentId': deploymentId,
      'endpointDomain': endpointDomain,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buttonId: pulumi.decodeInput(map['buttonId'], pulumi.decodeString),
      deploymentId: pulumi.decodeInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      endpointDomain: pulumi.decodeInput(
        map['endpointDomain'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
