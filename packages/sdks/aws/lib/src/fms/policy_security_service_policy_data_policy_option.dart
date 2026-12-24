// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_security_service_policy_data_policy_option_network_acl_common_policy.dart';
import 'policy_security_service_policy_data_policy_option_network_firewall_policy.dart';
import 'policy_security_service_policy_data_policy_option_third_party_firewall_policy.dart';

class const PolicySecurityServicePolicyDataPolicyOption({
  /// Network ACL rules applied across accounts in the AWS Organization. See the `networkAclCommonPolicy` block.
  final pulumi.Input<
    PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicy?
  >?
  networkAclCommonPolicy,

  /// Network Firewall policy options that configure a centralized deployment model. See the `networkFirewallPolicy` block.
  final pulumi.Input<
    PolicySecurityServicePolicyDataPolicyOptionNetworkFirewallPolicy?
  >?
  networkFirewallPolicy,

  /// Third-party firewall policy options. See the `thirdPartyFirewallPolicy` block.
  final pulumi.Input<
    PolicySecurityServicePolicyDataPolicyOptionThirdPartyFirewallPolicy?
  >?
  thirdPartyFirewallPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkAclCommonPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicy,
            Map<String, dynamic>
          >(networkAclCommonPolicy, (value) => value.toMap()),
      'networkFirewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PolicySecurityServicePolicyDataPolicyOptionNetworkFirewallPolicy,
            Map<String, dynamic>
          >(networkFirewallPolicy, (value) => value.toMap()),
      'thirdPartyFirewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PolicySecurityServicePolicyDataPolicyOptionThirdPartyFirewallPolicy,
            Map<String, dynamic>
          >(thirdPartyFirewallPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkAclCommonPolicy: pulumi.decodeOptionalObjectInput(
        map['networkAclCommonPolicy'],
        PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicy
            .fromMap,
      ),
      networkFirewallPolicy: pulumi.decodeOptionalObjectInput(
        map['networkFirewallPolicy'],
        PolicySecurityServicePolicyDataPolicyOptionNetworkFirewallPolicy
            .fromMap,
      ),
      thirdPartyFirewallPolicy: pulumi.decodeOptionalObjectInput(
        map['thirdPartyFirewallPolicy'],
        PolicySecurityServicePolicyDataPolicyOptionThirdPartyFirewallPolicy
            .fromMap,
      ),
    );
  }
}
