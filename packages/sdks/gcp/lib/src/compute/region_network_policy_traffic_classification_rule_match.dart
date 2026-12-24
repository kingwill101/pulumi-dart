// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_network_policy_traffic_classification_rule_match_layer4_config.dart';

class const RegionNetworkPolicyTrafficClassificationRuleMatch({
  /// CIDR IP address range. Maximum number of destination CIDR IP ranges allowed is 5000.
  final pulumi.Input<List<String>?>? destIpRanges,

  /// Pairs of IP protocols and ports that the rule should match.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedMatchLayer4Configs"&gt;&lt;/a&gt;The `layer4Configs` block supports:
  required final pulumi.Input<
    List<RegionNetworkPolicyTrafficClassificationRuleMatchLayer4Config>
  >
  layer4Configs,

  /// CIDR IP address range. Maximum number of source CIDR IP ranges allowed is 5000.
  final pulumi.Input<List<String>?>? srcIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destIpRanges': ?destIpRanges,
      'layer4Configs':
          pulumi.Input.mapInputValue<
            List<RegionNetworkPolicyTrafficClassificationRuleMatchLayer4Config>,
            List<Map<String, dynamic>>
          >(
            layer4Configs,
            (value) =>
                pulumi.Input.encodeList<
                  RegionNetworkPolicyTrafficClassificationRuleMatchLayer4Config,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'srcIpRanges': ?srcIpRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destIpRanges: pulumi.decodeOptionalInput(
        map['destIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      layer4Configs: pulumi.decodeInput(
        map['layer4Configs'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionNetworkPolicyTrafficClassificationRuleMatchLayer4Config.fromMap,
        ),
      ),
      srcIpRanges: pulumi.decodeOptionalInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
