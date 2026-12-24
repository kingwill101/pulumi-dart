// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_http_rule_to_operation_mcp_method.dart';

class const AuthzPolicyHttpRuleToOperationMcp({
  /// If specified, matches on the MCP protocol’s non-access specific methods namely: * initialize/ * completion/ * logging/ * notifications/ * ping
  /// Default value is `SKIP_BASE_PROTOCOL_METHODS`.
  /// Possible values are: `SKIP_BASE_PROTOCOL_METHODS`, `MATCH_BASE_PROTOCOL_METHODS`.
  final pulumi.Input<String?>? baseProtocolMethodsOption,

  /// Defines a set of MCP methods and associated parameters to match on. It is recommended to use this field to match on tools, prompts and resource accesses while setting the includeBaseProtocolMethods to true to match on all the other MCP protocol methods.
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyHttpRuleToOperationMcpMethod>?>? methods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseProtocolMethodsOption': ?baseProtocolMethodsOption,
      'methods':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyHttpRuleToOperationMcpMethod>,
            List<Map<String, dynamic>>
          >(
            methods,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyHttpRuleToOperationMcpMethod,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseProtocolMethodsOption: pulumi.decodeOptionalInput(
        map['baseProtocolMethodsOption'],
        pulumi.decodeString,
      ),
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthzPolicyHttpRuleToOperationMcpMethod.fromMap,
        ),
      ),
    );
  }
}
