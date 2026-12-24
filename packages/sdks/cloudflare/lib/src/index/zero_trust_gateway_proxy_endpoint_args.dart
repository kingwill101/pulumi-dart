// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_gateway_proxy_endpoint_zero_trust_gateway_proxy_endpoint_args_doc}
/// The set of arguments for ZeroTrustGatewayProxyEndpoint.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_gateway_proxy_endpoint_zero_trust_gateway_proxy_endpoint_args_doc}
class const ZeroTrustGatewayProxyEndpointArgs({
  /// Specify the Cloudflare account identifier.
  required final pulumi.Input<String> accountId,

  /// Specify the list of CIDRs to restrict ingress connections.
  final pulumi.Input<List<String>?>? ips,

  /// The proxy endpoint kind
  /// Available values: "ip", "identity".
  final pulumi.Input<String?>? kind,

  /// Specify the name of the proxy endpoint.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'ips': ?ips,
      'kind': ?kind,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
