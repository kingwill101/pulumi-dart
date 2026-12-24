// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiIndexEndpointPrivateServiceConnectConfigPscAutomationConfig({
  /// The full name of the Google Compute Engine [network](https://cloud.google.com/compute/docs/networks-and-firewalls#networks). [Format](https://cloud.google.com/compute/docs/reference/rest/v1/networks/get): projects/{project}/global/networks/{network}.
  required final pulumi.Input<String> network,

  /// Project id used to create forwarding rule.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'network': network, 'projectId': projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
