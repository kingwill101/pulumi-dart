// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_rule_group_rule_action_block_custom_response_response_header.dart';

class const GetManagedRuleGroupRuleActionBlockCustomResponse({
  /// Key of the custom response body to use.
  required final pulumi.Input<String> customResponseBodyKey,

  /// HTTP response code returned.
  required final pulumi.Input<int> responseCode,

  /// Headers included in the response. See `responseHeader` Block for details.
  required final pulumi.Input<
    List<GetManagedRuleGroupRuleActionBlockCustomResponseResponseHeader>
  >
  responseHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customResponseBodyKey': customResponseBodyKey,
      'responseCode': responseCode,
      'responseHeaders':
          pulumi.Input.mapInputValue<
            List<
              GetManagedRuleGroupRuleActionBlockCustomResponseResponseHeader
            >,
            List<Map<String, dynamic>>
          >(
            responseHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleActionBlockCustomResponseResponseHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customResponseBodyKey: pulumi.decodeInput(
        map['customResponseBodyKey'],
        pulumi.decodeString,
      ),
      responseCode: pulumi.decodeInput(map['responseCode'], pulumi.decodeInt),
      responseHeaders: pulumi.decodeInput(
        map['responseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupRuleActionBlockCustomResponseResponseHeader
              .fromMap,
        ),
      ),
    );
  }
}
