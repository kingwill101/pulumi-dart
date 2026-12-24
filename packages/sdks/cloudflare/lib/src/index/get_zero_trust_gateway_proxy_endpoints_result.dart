// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayProxyEndpointsResult({
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> id,

  /// For `kind: ip`: Specify the list of CIDRs to restrict ingress connections.
  required final pulumi.Input<List<String>> ips,

  /// The proxy endpoint kind
  /// Available values: "ip", "identity".
  required final pulumi.Input<String> kind,

  /// Specify the name of the proxy endpoint.
  required final pulumi.Input<String> name,

  /// Specify the subdomain to use as the destination in the proxy client.
  required final pulumi.Input<String> subdomain,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'ips': ips,
      'kind': kind,
      'name': name,
      'subdomain': subdomain,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ips: pulumi.decodeInput(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subdomain: pulumi.decodeInput(map['subdomain'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
