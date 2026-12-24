// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_rule_matcher_layer4_config_response_compute_beta.dart';
import 'firewall_policy_rule_secure_tag_response_compute_beta.dart';

/// Represents a match condition that incoming traffic is evaluated against. Exactly one field must be specified.
class const FirewallPolicyRuleMatcherResponseComputeBeta({
  /// Address groups which should be matched against the traffic destination. Maximum number of destination address groups is 10.
  required final pulumi.Input<List<String>> destAddressGroups,

  /// Fully Qualified Domain Name (FQDN) which should be matched against traffic destination. Maximum number of destination fqdn allowed is 100.
  required final pulumi.Input<List<String>> destFqdns,

  /// CIDR IP address range. Maximum number of destination CIDR IP ranges allowed is 5000.
  required final pulumi.Input<List<String>> destIpRanges,

  /// Region codes whose IP addresses will be used to match for destination of traffic. Should be specified as 2 letter country code defined as per ISO 3166 alpha-2 country codes. ex."US" Maximum number of dest region codes allowed is 5000.
  required final pulumi.Input<List<String>> destRegionCodes,

  /// Names of Network Threat Intelligence lists. The IPs in these lists will be matched against traffic destination.
  required final pulumi.Input<List<String>> destThreatIntelligences,

  /// Pairs of IP protocols and ports that the rule should match.
  required final pulumi.Input<
    List<FirewallPolicyRuleMatcherLayer4ConfigResponseComputeBeta>
  >
  layer4Configs,

  /// Address groups which should be matched against the traffic source. Maximum number of source address groups is 10.
  required final pulumi.Input<List<String>> srcAddressGroups,

  /// Fully Qualified Domain Name (FQDN) which should be matched against traffic source. Maximum number of source fqdn allowed is 100.
  required final pulumi.Input<List<String>> srcFqdns,

  /// CIDR IP address range. Maximum number of source CIDR IP ranges allowed is 5000.
  required final pulumi.Input<List<String>> srcIpRanges,

  /// Region codes whose IP addresses will be used to match for source of traffic. Should be specified as 2 letter country code defined as per ISO 3166 alpha-2 country codes. ex."US" Maximum number of source region codes allowed is 5000.
  required final pulumi.Input<List<String>> srcRegionCodes,

  /// List of secure tag values, which should be matched at the source of the traffic. For INGRESS rule, if all the srcSecureTag are INEFFECTIVE, and there is no srcIpRange, this rule will be ignored. Maximum number of source tag values allowed is 256.
  required final pulumi.Input<
    List<FirewallPolicyRuleSecureTagResponseComputeBeta>
  >
  srcSecureTags,

  /// Names of Network Threat Intelligence lists. The IPs in these lists will be matched against traffic source.
  required final pulumi.Input<List<String>> srcThreatIntelligences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destAddressGroups': destAddressGroups,
      'destFqdns': destFqdns,
      'destIpRanges': destIpRanges,
      'destRegionCodes': destRegionCodes,
      'destThreatIntelligences': destThreatIntelligences,
      'layer4Configs':
          pulumi.Input.mapInputValue<
            List<FirewallPolicyRuleMatcherLayer4ConfigResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            layer4Configs,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleMatcherLayer4ConfigResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'srcAddressGroups': srcAddressGroups,
      'srcFqdns': srcFqdns,
      'srcIpRanges': srcIpRanges,
      'srcRegionCodes': srcRegionCodes,
      'srcSecureTags':
          pulumi.Input.mapInputValue<
            List<FirewallPolicyRuleSecureTagResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            srcSecureTags,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleSecureTagResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'srcThreatIntelligences': srcThreatIntelligences,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destAddressGroups: pulumi.decodeInput(
        map['destAddressGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destFqdns: pulumi.decodeInput(
        map['destFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destIpRanges: pulumi.decodeInput(
        map['destIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destRegionCodes: pulumi.decodeInput(
        map['destRegionCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destThreatIntelligences: pulumi.decodeInput(
        map['destThreatIntelligences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      layer4Configs: pulumi.decodeInput(
        map['layer4Configs'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleMatcherLayer4ConfigResponseComputeBeta.fromMap,
        ),
      ),
      srcAddressGroups: pulumi.decodeInput(
        map['srcAddressGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcFqdns: pulumi.decodeInput(
        map['srcFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcIpRanges: pulumi.decodeInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcRegionCodes: pulumi.decodeInput(
        map['srcRegionCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcSecureTags: pulumi.decodeInput(
        map['srcSecureTags'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleSecureTagResponseComputeBeta.fromMap,
        ),
      ),
      srcThreatIntelligences: pulumi.decodeInput(
        map['srcThreatIntelligences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
