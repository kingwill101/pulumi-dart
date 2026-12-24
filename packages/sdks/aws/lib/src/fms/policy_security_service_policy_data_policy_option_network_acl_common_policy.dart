// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_security_service_policy_data_policy_option_network_acl_common_policy_network_acl_entry_set.dart';

class const PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicy({
  /// Network ACL entries for the Network ACL policy. See the `networkAclEntrySet` block.
  final pulumi.Input<
    PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySet?
  >?
  networkAclEntrySet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkAclEntrySet':
          ?pulumi.Input.mapOptionalInputValue<
            PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySet,
            Map<String, dynamic>
          >(networkAclEntrySet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkAclEntrySet: pulumi.decodeOptionalObjectInput(
        map['networkAclEntrySet'],
        PolicySecurityServicePolicyDataPolicyOptionNetworkAclCommonPolicyNetworkAclEntrySet
            .fromMap,
      ),
    );
  }
}
