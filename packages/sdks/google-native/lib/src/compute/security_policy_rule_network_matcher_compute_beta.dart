// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_network_matcher_user_defined_field_match_compute_beta.dart';

/// Represents a match condition that incoming network traffic is evaluated against.
class const SecurityPolicyRuleNetworkMatcherComputeBeta({
  /// Destination IPv4/IPv6 addresses or CIDR prefixes, in standard text format.
  final pulumi.Input<List<String>?>? destIpRanges,

  /// Destination port numbers for TCP/UDP/SCTP. Each element can be a 16-bit unsigned decimal number (e.g. "80") or range (e.g. "0-1023").
  final pulumi.Input<List<String>?>? destPorts,

  /// IPv4 protocol / IPv6 next header (after extension headers). Each element can be an 8-bit unsigned decimal number (e.g. "6"), range (e.g. "253-254"), or one of the following protocol names: "tcp", "udp", "icmp", "esp", "ah", "ipip", or "sctp".
  final pulumi.Input<List<String>?>? ipProtocols,

  /// BGP Autonomous System Number associated with the source IP address.
  final pulumi.Input<List<int>?>? srcAsns,

  /// Source IPv4/IPv6 addresses or CIDR prefixes, in standard text format.
  final pulumi.Input<List<String>?>? srcIpRanges,

  /// Source port numbers for TCP/UDP/SCTP. Each element can be a 16-bit unsigned decimal number (e.g. "80") or range (e.g. "0-1023").
  final pulumi.Input<List<String>?>? srcPorts,

  /// Two-letter ISO 3166-1 alpha-2 country code associated with the source IP address.
  final pulumi.Input<List<String>?>? srcRegionCodes,

  /// User-defined fields. Each element names a defined field and lists the matching values for that field.
  final pulumi.Input<
    List<SecurityPolicyRuleNetworkMatcherUserDefinedFieldMatchComputeBeta>?
  >?
  userDefinedFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destIpRanges': ?destIpRanges,
      'destPorts': ?destPorts,
      'ipProtocols': ?ipProtocols,
      'srcAsns': ?srcAsns,
      'srcIpRanges': ?srcIpRanges,
      'srcPorts': ?srcPorts,
      'srcRegionCodes': ?srcRegionCodes,
      'userDefinedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SecurityPolicyRuleNetworkMatcherUserDefinedFieldMatchComputeBeta
            >,
            List<Map<String, dynamic>>
          >(
            userDefinedFields,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRuleNetworkMatcherUserDefinedFieldMatchComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destIpRanges: pulumi.decodeOptionalInput(
        map['destIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destPorts: pulumi.decodeOptionalInput(
        map['destPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipProtocols: pulumi.decodeOptionalInput(
        map['ipProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcAsns: pulumi.decodeOptionalInput(
        map['srcAsns'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      srcIpRanges: pulumi.decodeOptionalInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcPorts: pulumi.decodeOptionalInput(
        map['srcPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcRegionCodes: pulumi.decodeOptionalInput(
        map['srcRegionCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userDefinedFields: pulumi.decodeOptionalInput(
        map['userDefinedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRuleNetworkMatcherUserDefinedFieldMatchComputeBeta
              .fromMap,
        ),
      ),
    );
  }
}
