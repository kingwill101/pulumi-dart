// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'teams_rule_rule_settings_dns_resolvers_ipv4.dart';
import 'teams_rule_rule_settings_dns_resolvers_ipv6.dart';

class const TeamsRuleRuleSettingsDnsResolvers({
  final pulumi.Input<List<TeamsRuleRuleSettingsDnsResolversIpv4>?>? ipv4s,
  final pulumi.Input<List<TeamsRuleRuleSettingsDnsResolversIpv6>?>? ipv6s,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4s':
          ?pulumi.Input.mapOptionalInputValue<
            List<TeamsRuleRuleSettingsDnsResolversIpv4>,
            List<Map<String, dynamic>>
          >(
            ipv4s,
            (value) =>
                pulumi.Input.encodeList<
                  TeamsRuleRuleSettingsDnsResolversIpv4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6s':
          ?pulumi.Input.mapOptionalInputValue<
            List<TeamsRuleRuleSettingsDnsResolversIpv6>,
            List<Map<String, dynamic>>
          >(
            ipv6s,
            (value) =>
                pulumi.Input.encodeList<
                  TeamsRuleRuleSettingsDnsResolversIpv6,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4s: pulumi.decodeOptionalInput(
        map['ipv4s'],
        (value) => pulumi.decodeObjectList(
          value,
          TeamsRuleRuleSettingsDnsResolversIpv4.fromMap,
        ),
      ),
      ipv6s: pulumi.decodeOptionalInput(
        map['ipv6s'],
        (value) => pulumi.decodeObjectList(
          value,
          TeamsRuleRuleSettingsDnsResolversIpv6.fromMap,
        ),
      ),
    );
  }
}
