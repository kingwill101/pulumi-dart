// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentGatewayNetworkConfigDnsPeeringConfig({
  /// The list of domain names to peer for DNS resolution. Each entry
  /// must be a fully qualified domain name ending with a dot
  /// (for example, `example.com.`).
  required final pulumi.Input<List<String>> domains,

  /// The URI of the target VPC network for DNS peering. Must be of the
  /// form `projects/{project}/global/networks/{network}`.
  required final pulumi.Input<String> targetNetwork,

  /// The ID of the project that hosts the target VPC network for DNS
  /// peering.
  required final pulumi.Input<String> targetProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domains': domains,
      'targetNetwork': targetNetwork,
      'targetProject': targetProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetNetwork: pulumi.decodeInput(
        map['targetNetwork'],
        pulumi.decodeString,
      ),
      targetProject: pulumi.decodeInput(
        map['targetProject'],
        pulumi.decodeString,
      ),
    );
  }
}
