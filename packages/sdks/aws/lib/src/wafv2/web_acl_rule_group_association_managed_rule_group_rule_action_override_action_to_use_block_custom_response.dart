// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_group_association_managed_rule_group_rule_action_override_action_to_use_block_custom_response_response_header.dart';

class const WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseBlockCustomResponse({
  /// Key of a custom response body to use.
  final pulumi.Input<String?>? customResponseBodyKey,

  /// HTTP response code to return (200-599).
  required final pulumi.Input<int> responseCode,

  /// Headers to include in the response. See below.
  final pulumi.Input<
    List<
      WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseBlockCustomResponseResponseHeader
    >?
  >?
  responseHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customResponseBodyKey': ?customResponseBodyKey,
      'responseCode': responseCode,
      'responseHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseBlockCustomResponseResponseHeader
            >,
            List<Map<String, dynamic>>
          >(
            responseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseBlockCustomResponseResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customResponseBodyKey: pulumi.decodeOptionalInput(
        map['customResponseBodyKey'],
        pulumi.decodeString,
      ),
      responseCode: pulumi.decodeInput(map['responseCode'], pulumi.decodeInt),
      responseHeaders: pulumi.decodeOptionalInput(
        map['responseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleGroupAssociationManagedRuleGroupRuleActionOverrideActionToUseBlockCustomResponseResponseHeader
              .fromMap,
        ),
      ),
    );
  }
}
