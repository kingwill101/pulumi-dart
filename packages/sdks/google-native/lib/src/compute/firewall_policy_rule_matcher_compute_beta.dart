// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_rule_matcher_layer4_config_compute_beta.dart';
import 'firewall_policy_rule_secure_tag_compute_beta.dart';

/// Represents a match condition that incoming traffic is evaluated against. Exactly one field must be specified.
class const FirewallPolicyRuleMatcherComputeBeta({
  /// Address groups which should be matched against the traffic destination. Maximum number of destination address groups is 10.
  final pulumi.Input<List<String>?>? destAddressGroups,

  /// Fully Qualified Domain Name (FQDN) which should be matched against traffic destination. Maximum number of destination fqdn allowed is 100.
  final pulumi.Input<List<String>?>? destFqdns,

  /// CIDR IP address range. Maximum number of destination CIDR IP ranges allowed is 5000.
  final pulumi.Input<List<String>?>? destIpRanges,

  /// Region codes whose IP addresses will be used to match for destination of traffic. Should be specified as 2 letter country code defined as per ISO 3166 alpha-2 country codes. ex."US" Maximum number of dest region codes allowed is 5000.
  final pulumi.Input<List<String>?>? destRegionCodes,

  /// Names of Network Threat Intelligence lists. The IPs in these lists will be matched against traffic destination.
  final pulumi.Input<List<String>?>? destThreatIntelligences,

  /// Pairs of IP protocols and ports that the rule should match.
  final pulumi.Input<List<FirewallPolicyRuleMatcherLayer4ConfigComputeBeta>?>?
  layer4Configs,

  /// Address groups which should be matched against the traffic source. Maximum number of source address groups is 10.
  final pulumi.Input<List<String>?>? srcAddressGroups,

  /// Fully Qualified Domain Name (FQDN) which should be matched against traffic source. Maximum number of source fqdn allowed is 100.
  final pulumi.Input<List<String>?>? srcFqdns,

  /// CIDR IP address range. Maximum number of source CIDR IP ranges allowed is 5000.
  final pulumi.Input<List<String>?>? srcIpRanges,

  /// Region codes whose IP addresses will be used to match for source of traffic. Should be specified as 2 letter country code defined as per ISO 3166 alpha-2 country codes. ex."US" Maximum number of source region codes allowed is 5000.
  final pulumi.Input<List<String>?>? srcRegionCodes,

  /// List of secure tag values, which should be matched at the source of the traffic. For INGRESS rule, if all the srcSecureTag are INEFFECTIVE, and there is no srcIpRange, this rule will be ignored. Maximum number of source tag values allowed is 256.
  final pulumi.Input<List<FirewallPolicyRuleSecureTagComputeBeta>?>?
  srcSecureTags,

  /// Names of Network Threat Intelligence lists. The IPs in these lists will be matched against traffic source.
  final pulumi.Input<List<String>?>? srcThreatIntelligences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destAddressGroups': ?destAddressGroups,
      'destFqdns': ?destFqdns,
      'destIpRanges': ?destIpRanges,
      'destRegionCodes': ?destRegionCodes,
      'destThreatIntelligences': ?destThreatIntelligences,
      'layer4Configs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyRuleMatcherLayer4ConfigComputeBeta>,
            List<Map<String, dynamic>>
          >(
            layer4Configs,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleMatcherLayer4ConfigComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'srcAddressGroups': ?srcAddressGroups,
      'srcFqdns': ?srcFqdns,
      'srcIpRanges': ?srcIpRanges,
      'srcRegionCodes': ?srcRegionCodes,
      'srcSecureTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyRuleSecureTagComputeBeta>,
            List<Map<String, dynamic>>
          >(
            srcSecureTags,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyRuleSecureTagComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'srcThreatIntelligences': ?srcThreatIntelligences,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destAddressGroups: pulumi.decodeOptionalInput(
        map['destAddressGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destFqdns: pulumi.decodeOptionalInput(
        map['destFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destIpRanges: pulumi.decodeOptionalInput(
        map['destIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destRegionCodes: pulumi.decodeOptionalInput(
        map['destRegionCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destThreatIntelligences: pulumi.decodeOptionalInput(
        map['destThreatIntelligences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      layer4Configs: pulumi.decodeOptionalInput(
        map['layer4Configs'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleMatcherLayer4ConfigComputeBeta.fromMap,
        ),
      ),
      srcAddressGroups: pulumi.decodeOptionalInput(
        map['srcAddressGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcFqdns: pulumi.decodeOptionalInput(
        map['srcFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcIpRanges: pulumi.decodeOptionalInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcRegionCodes: pulumi.decodeOptionalInput(
        map['srcRegionCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      srcSecureTags: pulumi.decodeOptionalInput(
        map['srcSecureTags'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyRuleSecureTagComputeBeta.fromMap,
        ),
      ),
      srcThreatIntelligences: pulumi.decodeOptionalInput(
        map['srcThreatIntelligences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
