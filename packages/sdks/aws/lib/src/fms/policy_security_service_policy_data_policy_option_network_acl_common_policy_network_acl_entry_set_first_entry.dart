// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_security_service_policy_data_policy_option_network_acl_common_policy_network_acl_entry_set_first_entry_icmp_type_code.dart';
import 'policy_security_service_policy_data_policy_option_network_acl_common_policy_network_acl_entry_set_first_entry_port_range.dart';

class const PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntry({
  /// IPv4 network range to allow or deny, in CIDR notation.
  final pulumi.Input<String?>? cidrBlock,

  /// Whether Firewall Manager creates an egress rule. If `false`, Firewall Manager creates an ingress rule.
  required final pulumi.Input<bool> egress,

  /// ICMP protocol configuration specifying the ICMP type and code. See the `icmpTypeCode` block.
  final pulumi.Input<
    List<
      PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntryIcmpTypeCode
    >?
  >?
  icmpTypeCodes,

  /// IPv6 network range to allow or deny, in CIDR notation.
  final pulumi.Input<String?>? ipv6CidrBlock,

  /// Port range configuration for the rule. See the `portRange` block.
  final pulumi.Input<
    List<
      PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntryPortRange
    >?
  >?
  portRanges,

  /// Protocol number. A value of `-1` means all protocols.
  required final pulumi.Input<String> protocol,

  /// Whether to allow or deny the traffic that matches the rule. Valid values: `allow`, `deny`.
  required final pulumi.Input<String> ruleAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlock': ?cidrBlock,
      'egress': egress,
      'icmpTypeCodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntryIcmpTypeCode
            >,
            List<Map<String, dynamic>>
          >(
            icmpTypeCodes,
            (value) =>
                pulumi.Input.encodeList<
                  PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntryIcmpTypeCode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'portRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntryPortRange
            >,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntryPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': protocol,
      'ruleAction': ruleAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      egress: pulumi.decodeInput(map['egress'], pulumi.decodeBool),
      icmpTypeCodes: pulumi.decodeOptionalInput(
        map['icmpTypeCodes'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntryIcmpTypeCode
              .fromMap,
        ),
      ),
      ipv6CidrBlock: pulumi.decodeOptionalInput(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      portRanges: pulumi.decodeOptionalInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySetFirstEntryPortRange
              .fromMap,
        ),
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      ruleAction: pulumi.decodeInput(map['ruleAction'], pulumi.decodeString),
    );
  }
}
