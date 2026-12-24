// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_response_dns_v1beta2.dart';

/// Result data returned by getResourceRecordSet.
class const GetResourceRecordSetDnsV1beta2Result({
  final String? kind,

  /// For example, www.example.com.
  final String? name,

  /// Configures dynamic query responses based on either the geo location of the querying user or a weighted round robin based routing policy. A valid ResourceRecordSet contains only rrdata (for static resolution) or a routing_policy (for dynamic resolution).
  final RRSetRoutingPolicyResponseDnsV1beta2? routingPolicy,

  /// As defined in RFC 1035 (section 5) and RFC 1034 (section 3.6.1) -- see examples.
  final List<String>? rrdatas,

  /// As defined in RFC 4034 (section 3.2).
  final List<String>? signatureRrdatas,

  /// Number of seconds that this ResourceRecordSet can be cached by resolvers.
  final int? ttl,

  /// The identifier of a supported record type. See the list of Supported DNS record types.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'name': ?name,
      'routingPolicy': ?routingPolicy?.toMap(),
      'rrdatas': ?rrdatas,
      'signatureRrdatas': ?signatureRrdatas,
      'ttl': ?ttl,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      routingPolicy: pulumi.decodeNullableObject(
        map['routingPolicy'],
        RRSetRoutingPolicyResponseDnsV1beta2.fromMap,
      ),
      rrdatas: pulumi.decodeOptional(
        map['rrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signatureRrdatas: pulumi.decodeOptional(
        map['signatureRrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
