// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_header_match_response_networksecurity_v1beta1.dart';

/// Specification of traffic destination attributes.
class const DestinationResponseNetworksecurityV1beta1({
  /// List of host names to match. Matched against the ":authority" header in http requests. At least one host should match. Each host can be an exact match, or a prefix match (example "mydomain.*") or a suffix match (example "*.myorg.com") or a presence (any) match "*".
  required final pulumi.Input<List<String>> hosts,

  /// Optional. Match against key:value pair in http header. Provides a flexible match based on HTTP headers, for potentially advanced use cases. At least one header should match. Avoid using header matches to make authorization decisions unless there is a strong guarantee that requests arrive through a trusted client or proxy.
  required final pulumi.Input<HttpHeaderMatchResponseNetworksecurityV1beta1>
  httpHeaderMatch,

  /// Optional. A list of HTTP methods to match. At least one method should match. Should not be set for gRPC services.
  required final pulumi.Input<List<String>> methods,

  /// List of destination ports to match. At least one port should match.
  required final pulumi.Input<List<int>> ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hosts': hosts,
      'httpHeaderMatch':
          pulumi.Input.mapInputValue<
            HttpHeaderMatchResponseNetworksecurityV1beta1,
            Map<String, dynamic>
          >(httpHeaderMatch, (value) => value.toMap()),
      'methods': methods,
      'ports': ports,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      httpHeaderMatch: pulumi.decodeObjectInput(
        map['httpHeaderMatch'],
        HttpHeaderMatchResponseNetworksecurityV1beta1.fromMap,
      ),
      methods: pulumi.decodeInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
