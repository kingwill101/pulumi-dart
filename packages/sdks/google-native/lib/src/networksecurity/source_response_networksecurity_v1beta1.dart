// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification of traffic source attributes.
class const SourceResponseNetworksecurityV1beta1({
  /// Optional. List of CIDR ranges to match based on source IP address. At least one IP block should match. Single IP (e.g., "1.2.3.4") and CIDR (e.g., "1.2.3.0/24") are supported. Authorization based on source IP alone should be avoided. The IP addresses of any load balancers or proxies should be considered untrusted.
  required final pulumi.Input<List<String>> ipBlocks,

  /// Optional. List of peer identities to match for authorization. At least one principal should match. Each peer can be an exact match, or a prefix match (example, "namespace/*") or a suffix match (example, "*/service-account") or a presence match "*". Authorization based on the principal name without certificate validation (configured by ServerTlsPolicy resource) is considered insecure.
  required final pulumi.Input<List<String>> principals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipBlocks': ipBlocks, 'principals': principals};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipBlocks: pulumi.decodeInput(
        map['ipBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principals: pulumi.decodeInput(
        map['principals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
