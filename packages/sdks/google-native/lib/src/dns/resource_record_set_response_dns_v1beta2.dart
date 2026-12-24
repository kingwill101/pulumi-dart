// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_response_dns_v1beta2.dart';

/// A unit of data that is returned by the DNS servers.
class const ResourceRecordSetResponseDnsV1beta2({
  required final pulumi.Input<String> kind,

  /// For example, www.example.com.
  required final pulumi.Input<String> name,

  /// Configures dynamic query responses based on either the geo location of the querying user or a weighted round robin based routing policy. A valid ResourceRecordSet contains only rrdata (for static resolution) or a routing_policy (for dynamic resolution).
  required final pulumi.Input<RRSetRoutingPolicyResponseDnsV1beta2>
  routingPolicy,

  /// As defined in RFC 1035 (section 5) and RFC 1034 (section 3.6.1) -- see examples.
  required final pulumi.Input<List<String>> rrdatas,

  /// As defined in RFC 4034 (section 3.2).
  required final pulumi.Input<List<String>> signatureRrdatas,

  /// Number of seconds that this ResourceRecordSet can be cached by resolvers.
  required final pulumi.Input<int> ttl,

  /// The identifier of a supported record type. See the list of Supported DNS record types.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'name': name,
      'routingPolicy':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyResponseDnsV1beta2,
            Map<String, dynamic>
          >(routingPolicy, (value) => value.toMap()),
      'rrdatas': rrdatas,
      'signatureRrdatas': signatureRrdatas,
      'ttl': ttl,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routingPolicy: pulumi.decodeObjectInput(
        map['routingPolicy'],
        RRSetRoutingPolicyResponseDnsV1beta2.fromMap,
      ),
      rrdatas: pulumi.decodeInput(
        map['rrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signatureRrdatas: pulumi.decodeInput(
        map['signatureRrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
