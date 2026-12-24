// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_network_firewall_policy_rule_match_layer4_config.dart';
import 'region_network_firewall_policy_rule_match_src_secure_tag.dart';

class const RegionNetworkFirewallPolicyRuleMatch({
  /// Address groups which should be matched against the traffic destination. Maximum number of destination address groups is 10.
  final pulumi.Input<List<String>?>? destAddressGroups,

  /// Fully Qualified Domain Name (FQDN) which should be matched against traffic destination. Maximum number of destination fqdn allowed is 100.
  final pulumi.Input<List<String>?>? destFqdns,

  /// CIDR IP address range. Maximum number of destination CIDR IP ranges allowed is 5000.
  final pulumi.Input<List<String>?>? destIpRanges,

  /// Network context of the traffic destination.
  /// Possible values are: `UNSPECIFIED`, `INTERNET`, `INTRA_VPC`, `NON_INTERNET`, `VPC_NETWORKS`.
  final pulumi.Input<String?>? destNetworkContext,

  /// (Optional, Beta)
  /// Network scope of the traffic destination.
  /// Possible values are: `UNSPECIFIED`, `INTERNET`, `INTRA_VPC`, `NON_INTERNET`, `VPC_NETWORKS`.
  final pulumi.Input<String?>? destNetworkScope,

  /// Region codes whose IP addresses will be used to match for destination of traffic. Should be specified as 2 letter country code defined as per ISO 3166 alpha-2 country codes. ex."US" Maximum number of dest region codes allowed is 5000.
  final pulumi.Input<List<String>?>? destRegionCodes,

  /// Names of Network Threat Intelligence lists. The IPs in these lists will be matched against traffic destination.
  final pulumi.Input<List<String>?>? destThreatIntelligences,

  /// Pairs of IP protocols and ports that the rule should match.
  /// Structure is documented below.
  required final pulumi.Input<
    List<RegionNetworkFirewallPolicyRuleMatchLayer4Config>
  >
  layer4Configs,

  /// Address groups which should be matched against the traffic source. Maximum number of source address groups is 10.
  final pulumi.Input<List<String>?>? srcAddressGroups,

  /// Fully Qualified Domain Name (FQDN) which should be matched against traffic source. Maximum number of source fqdn allowed is 100.
  final pulumi.Input<List<String>?>? srcFqdns,

  /// CIDR IP address range. Maximum number of source CIDR IP ranges allowed is 5000.
  final pulumi.Input<List<String>?>? srcIpRanges,

  /// Network context of the traffic source.
  /// Possible values are: `UNSPECIFIED`, `INTERNET`, `INTRA_VPC`, `NON_INTERNET`, `VPC_NETWORKS`.
  final pulumi.Input<String?>? srcNetworkContext,

  /// (Optional, Beta)
  /// Network scope of the traffic source.
  /// Possible values are: `UNSPECIFIED`, `INTERNET`, `INTRA_VPC`, `NON_INTERNET`, `VPC_NETWORKS`.
  final pulumi.Input<String?>? srcNetworkScope,

  /// Networks of the traffic source. It can be either a full or partial url.
  final pulumi.Input<List<String>?>? srcNetworks,

  /// Region codes whose IP addresses will be used to match for source of traffic. Should be specified as 2 letter country code defined as per ISO 3166 alpha-2 country codes. ex."US" Maximum number of source region codes allowed is 5000.
  final pulumi.Input<List<String>?>? srcRegionCodes,

  /// List of secure tag values, which should be matched at the source of the traffic. For INGRESS rule, if all the srcSecureTag are INEFFECTIVE, and there is no srcIpRange, this rule will be ignored. Maximum number of source tag values allowed is 256.
  /// Structure is documented below.
  final pulumi.Input<List<RegionNetworkFirewallPolicyRuleMatchSrcSecureTag>?>?
  srcSecureTags,

  /// Names of Network Threat Intelligence lists. The IPs in these lists will be matched against traffic source.
  ///
  ///
  /// &lt;a name="nestedMatchLayer4Configs"&gt;&lt;/a&gt;The `layer4Configs` block supports:
  final pulumi.Input<List<String>?>? srcThreatIntelligences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destAddressGroups': ?destAddressGroups,
      'destFqdns': ?destFqdns,
      'destIpRanges': ?destIpRanges,
      'destNetworkContext': ?destNetworkContext,
      'destNetworkScope': ?destNetworkScope,
      'destRegionCodes': ?destRegionCodes,
      'destThreatIntelligences': ?destThreatIntelligences,
      'layer4Configs':
          pulumi.Input.mapInputValue<
            List<RegionNetworkFirewallPolicyRuleMatchLayer4Config>,
            List<Map<String, dynamic>>
          >(
            layer4Configs,
            (value) =>
                pulumi.Input.encodeList<
                  RegionNetworkFirewallPolicyRuleMatchLayer4Config,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'srcAddressGroups': ?srcAddressGroups,
      'srcFqdns': ?srcFqdns,
      'srcIpRanges': ?srcIpRanges,
      'srcNetworkContext': ?srcNetworkContext,
      'srcNetworkScope': ?srcNetworkScope,
      'srcNetworks': ?srcNetworks,
      'srcRegionCodes': ?srcRegionCodes,
      'srcSecureTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionNetworkFirewallPolicyRuleMatchSrcSecureTag>,
            List<Map<String, dynamic>>
          >(
            srcSecureTags,
            (value) =>
                pulumi.Input.encodeList<
                  RegionNetworkFirewallPolicyRuleMatchSrcSecureTag,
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
      destNetworkContext: pulumi.decodeOptionalInput(
        map['destNetworkContext'],
        pulumi.decodeString,
      ),
      destNetworkScope: pulumi.decodeOptionalInput(
        map['destNetworkScope'],
        pulumi.decodeString,
      ),
      destRegionCodes: pulumi.decodeOptionalInput(
        map['destRegionCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destThreatIntelligences: pulumi.decodeOptionalInput(
        map['destThreatIntelligences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      layer4Configs: pulumi.decodeInput(
        map['layer4Configs'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionNetworkFirewallPolicyRuleMatchLayer4Config.fromMap,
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
      srcNetworkContext: pulumi.decodeOptionalInput(
        map['srcNetworkContext'],
        pulumi.decodeString,
      ),
      srcNetworkScope: pulumi.decodeOptionalInput(
        map['srcNetworkScope'],
        pulumi.decodeString,
      ),
      srcNetworks: pulumi.decodeOptionalInput(
        map['srcNetworks'],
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
          RegionNetworkFirewallPolicyRuleMatchSrcSecureTag.fromMap,
        ),
      ),
      srcThreatIntelligences: pulumi.decodeOptionalInput(
        map['srcThreatIntelligences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
