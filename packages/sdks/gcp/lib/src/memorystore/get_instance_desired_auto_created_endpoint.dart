// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceDesiredAutoCreatedEndpoint({
  /// Immutable. The IP version that the consumer endpoint will use.
  /// Default value is 'IPV4'. Possible values: ["IPV4", "IPV6"]
  required final pulumi.Input<String> ipVersion,

  /// Required. The consumer network where the IP address resides, in the form of
  /// projects/{project_id}/global/networks/{network_id}.
  required final pulumi.Input<String> network,

  /// Required. The consumer projectId where the forwarding rule is created from.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipVersion': ipVersion,
      'network': network,
      'projectId': projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipVersion: pulumi.decodeInput(map['ipVersion'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
