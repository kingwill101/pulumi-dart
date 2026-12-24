// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_network_matcher_user_defined_field_match_response_compute_beta.dart';

/// Represents a match condition that incoming network traffic is evaluated against.
class const SecurityPolicyRuleNetworkMatcherResponseComputeBeta({
  /// Destination IPv4/IPv6 addresses or CIDR prefixes, in standard text format.
  required final pulumi.Input<List<String>> destIpRanges,

  /// Destination port numbers for TCP/UDP/SCTP. Each element can be a 16-bit unsigned decimal number (e.g. "80") or range (e.g. "0-1023").
  required final pulumi.Input<List<String>> destPorts,

  /// IPv4 protocol / IPv6 next header (after extension headers). Each element can be an 8-bit unsigned decimal number (e.g. "6"), range (e.g. "253-254"), or one of the following protocol names: "tcp", "udp", "icmp", "esp", "ah", "ipip", or "sctp".
  required final pulumi.Input<List<String>> ipProtocols,

  /// BGP Autonomous System Number associated with the source IP address.
  required final pulumi.Input<List<int>> srcAsns,

  /// Source IPv4/IPv6 addresses or CIDR prefixes, in standard text format.
  required final pulumi.Input<List<String>> srcIpRanges,

  /// Source port numbers for TCP/UDP/SCTP. Each element can be a 16-bit unsigned decimal number (e.g. "80") or range (e.g. "0-1023").
  required final pulumi.Input<List<String>> srcPorts,

  /// Two-letter ISO 3166-1 alpha-2 country code associated with the source IP address.
  required final pulumi.Input<List<String>> srcRegionCodes,

  /// User-defined fields. Each element names a defined field and lists the matching values for that field.
  required final pulumi.Input<
    List<
      SecurityPolicyRuleNetworkMatcherUserDefinedFieldMatchResponseComputeBeta
    >
  >
  userDefinedFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destIpRanges': destIpRanges,
      'destPorts': destPorts,
      'ipProtocols': ipProtocols,
      'srcAsns': srcAsns,
      'srcIpRanges': srcIpRanges,
      'srcPorts': srcPorts,
      'srcRegionCodes': srcRegionCodes,
      'userDefinedFields':
          pulumi.Input.mapInputValue<
            List<
              SecurityPolicyRuleNetworkMatcherUserDefinedFieldMatchResponseComputeBeta
            >,
            List<Map<String, dynamic>>
          >(
            userDefinedFields,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRuleNetworkMatcherUserDefinedFieldMatchResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destIpRanges: pulumi.decodeInput(
        map['destIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destPorts: pulumi.decodeInput(
        map['destPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipProtocols: pulumi.decodeInput(
        map['ipProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcAsns: pulumi.decodeInput(
        map['srcAsns'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      srcIpRanges: pulumi.decodeInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcPorts: pulumi.decodeInput(
        map['srcPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcRegionCodes: pulumi.decodeInput(
        map['srcRegionCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userDefinedFields: pulumi.decodeInput(
        map['userDefinedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRuleNetworkMatcherUserDefinedFieldMatchResponseComputeBeta
              .fromMap,
        ),
      ),
    );
  }
}
