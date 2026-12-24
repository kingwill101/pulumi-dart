// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceDiscoveryEndpoint({
  /// Output only. IP address of the exposed endpoint clients connect to.
  required final pulumi.Input<String> address,

  /// Output only. The network where the IP address of the discovery endpoint will be
  /// reserved, in the form of
  /// projects/{network_project}/global/networks/{network_id}.
  required final pulumi.Input<String> network,

  /// Output only. The port number of the exposed endpoint.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'network': network,
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
