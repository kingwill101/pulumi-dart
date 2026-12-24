// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_http_rule_to_operation_mcp_method_param.dart';

class const AuthzPolicyHttpRuleToOperationMcpMethod({
  /// The MCP method to match against. Allowed values are as follows:
  /// 1) “tools”, “prompts”, “resources” - these will match against all sub methods under the respective methods.
  /// 2) “prompts/list”, “tools/list”, “resources/list”, “resources/templates/list”
  /// 3) “prompts/get”, “tools/call”, “resources/subscribe”, “resources/unsubscribe”, “resources/read”
  /// Params cannot be specified for categories 1) and 2).
  required final pulumi.Input<String> name,

  /// MCP method parameters to match against.
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyHttpRuleToOperationMcpMethodParam>?>?
  params,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyHttpRuleToOperationMcpMethodParam>,
            List<Map<String, dynamic>>
          >(
            params,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyHttpRuleToOperationMcpMethodParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      params: pulumi.decodeOptionalInput(
        map['params'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthzPolicyHttpRuleToOperationMcpMethodParam.fromMap,
        ),
      ),
    );
  }
}
