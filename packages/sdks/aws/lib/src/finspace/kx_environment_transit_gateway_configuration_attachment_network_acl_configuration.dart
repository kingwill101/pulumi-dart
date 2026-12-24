// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kx_environment_transit_gateway_configuration_attachment_network_acl_configuration_icmp_type_code.dart';
import 'kx_environment_transit_gateway_configuration_attachment_network_acl_configuration_port_range.dart';

class const KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfiguration({
  /// IPv4 network range to allow or deny, in CIDR notation. The specified CIDR block is modified to its canonical form. For example, `100.68.0.18/18` will be converted to `100.68.0.0/18`.
  required final pulumi.Input<String> cidrBlock,

  /// ICMP protocol that consists of the ICMP type and code. Defined below.
  final pulumi.Input<
    KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfigurationIcmpTypeCode?
  >?
  icmpTypeCode,

  /// Range of ports the rule applies to. Defined below.
  final pulumi.Input<
    KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfigurationPortRange?
  >?
  portRange,

  /// Protocol number. A value of `1` means all the protocols.
  required final pulumi.Input<String> protocol,

  /// Whether to `allow` or `deny` the traffic that matches the rule.
  required final pulumi.Input<String> ruleAction,

  /// Rule number for the entry. All the network ACL entries are processed in ascending order by rule number.
  required final pulumi.Input<int> ruleNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlock': cidrBlock,
      'icmpTypeCode':
          ?pulumi.Input.mapOptionalInputValue<
            KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfigurationIcmpTypeCode,
            Map<String, dynamic>
          >(icmpTypeCode, (value) => value.toMap()),
      'portRange':
          ?pulumi.Input.mapOptionalInputValue<
            KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfigurationPortRange,
            Map<String, dynamic>
          >(portRange, (value) => value.toMap()),
      'protocol': protocol,
      'ruleAction': ruleAction,
      'ruleNumber': ruleNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeInput(map['cidrBlock'], pulumi.decodeString),
      icmpTypeCode: pulumi.decodeOptionalObjectInput(
        map['icmpTypeCode'],
        KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfigurationIcmpTypeCode
            .fromMap,
      ),
      portRange: pulumi.decodeOptionalObjectInput(
        map['portRange'],
        KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfigurationPortRange
            .fromMap,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      ruleAction: pulumi.decodeInput(map['ruleAction'], pulumi.decodeString),
      ruleNumber: pulumi.decodeInput(map['ruleNumber'], pulumi.decodeInt),
    );
  }
}
