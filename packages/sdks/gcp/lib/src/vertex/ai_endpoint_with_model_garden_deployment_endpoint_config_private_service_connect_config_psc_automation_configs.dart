// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiEndpointWithModelGardenDeploymentEndpointConfigPrivateServiceConnectConfigPscAutomationConfigs({
  /// (Output)
  /// Output only. Error message if the PSC service automation failed.
  final pulumi.Input<String?>? errorMessage,

  /// (Output)
  /// Output only. Forwarding rule created by the PSC service automation.
  final pulumi.Input<String?>? forwardingRule,

  /// (Output)
  /// Output only. IP address rule created by the PSC service automation.
  final pulumi.Input<String?>? ipAddress,

  /// Required. The full name of the Google Compute Engine network.
  /// Format: projects/{project}/global/networks/{network}.
  required final pulumi.Input<String> network,

  /// Required. Project id used to create forwarding rule.
  required final pulumi.Input<String> projectId,

  /// (Output)
  /// Output only. The state of the PSC service automation.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorMessage': ?errorMessage,
      'forwardingRule': ?forwardingRule,
      'ipAddress': ?ipAddress,
      'network': network,
      'projectId': projectId,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      forwardingRule: pulumi.decodeOptionalInput(
        map['forwardingRule'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
