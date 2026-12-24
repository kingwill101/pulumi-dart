// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TlsRouteRuleMatch({
  /// ALPN (Application-Layer Protocol Negotiation) to match against. Examples: "http/1.1", "h2". At least one of sniHost and alpn is required. Up to 5 alpns across all matches can be set.
  final pulumi.Input<List<String>?>? alpns,

  /// SNI (server name indicator) to match against. SNI will be matched against all wildcard domains, i.e. www.example.com will be first matched against www.example.com, then *.example.com, then *.com.
  /// Partial wildcards are not supported, and values like *w.example.com are invalid. At least one of sniHost and alpn is required. Up to 5 sni hosts across all matches can be set.
  final pulumi.Input<List<String>?>? sniHosts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alpns': ?alpns, 'sniHosts': ?sniHosts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alpns: pulumi.decodeOptionalInput(
        map['alpns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sniHosts: pulumi.decodeOptionalInput(
        map['sniHosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
