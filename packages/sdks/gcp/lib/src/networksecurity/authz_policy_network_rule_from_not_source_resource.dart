// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_network_rule_from_not_source_resource_iam_service_account.dart';
import 'authz_policy_network_rule_from_not_source_resource_tag_value_id_set.dart';

class const AuthzPolicyNetworkRuleFromNotSourceResource({
  /// An IAM service account to match against the source service account of the VM sending the request.
  /// Structure is documented below.
  final pulumi.Input<
    AuthzPolicyNetworkRuleFromNotSourceResourceIamServiceAccount?
  >?
  iamServiceAccount,

  /// A list of resource tag value permanent IDs to match against the resource manager tags value associated with the source VM of a request.
  /// Structure is documented below.
  final pulumi.Input<AuthzPolicyNetworkRuleFromNotSourceResourceTagValueIdSet?>?
  tagValueIdSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamServiceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            AuthzPolicyNetworkRuleFromNotSourceResourceIamServiceAccount,
            Map<String, dynamic>
          >(iamServiceAccount, (value) => value.toMap()),
      'tagValueIdSet':
          ?pulumi.Input.mapOptionalInputValue<
            AuthzPolicyNetworkRuleFromNotSourceResourceTagValueIdSet,
            Map<String, dynamic>
          >(tagValueIdSet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamServiceAccount: pulumi.decodeOptionalObjectInput(
        map['iamServiceAccount'],
        AuthzPolicyNetworkRuleFromNotSourceResourceIamServiceAccount.fromMap,
      ),
      tagValueIdSet: pulumi.decodeOptionalObjectInput(
        map['tagValueIdSet'],
        AuthzPolicyNetworkRuleFromNotSourceResourceTagValueIdSet.fromMap,
      ),
    );
  }
}
