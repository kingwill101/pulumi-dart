// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustGatewayProxyEndpoint resources.
class const ZeroTrustGatewayProxyEndpointState({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Specify the list of CIDRs to restrict ingress connections.
  final pulumi.Input<List<String>?>? ips,

  /// The proxy endpoint kind
  /// Available values: "ip", "identity".
  final pulumi.Input<String?>? kind,

  /// Specify the name of the proxy endpoint.
  final pulumi.Input<String?>? name,

  /// Specify the subdomain to use as the destination in the proxy client.
  final pulumi.Input<String?>? subdomain,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'ips': ?ips,
      'kind': ?kind,
      'name': ?name,
      'subdomain': ?subdomain,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subdomain: pulumi.decodeOptionalInput(
        map['subdomain'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
