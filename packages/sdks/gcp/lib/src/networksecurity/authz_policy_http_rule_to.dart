// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_http_rule_to_not_operation.dart';
import 'authz_policy_http_rule_to_operation.dart';

class const AuthzPolicyHttpRuleTo({
  /// Describes properties of one or more targets of a request. At least one of operations or notOperations must be specified. Limited to 1 operation.
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyHttpRuleToNotOperation>?>? notOperations,

  /// Describes properties of one or more targets of a request. At least one of operations or notOperations must be specified. Limited to 1 operation.
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyHttpRuleToOperation>?>? operations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notOperations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyHttpRuleToNotOperation>,
            List<Map<String, dynamic>>
          >(
            notOperations,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyHttpRuleToNotOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyHttpRuleToOperation>,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyHttpRuleToOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notOperations: pulumi.decodeOptionalInput(
        map['notOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthzPolicyHttpRuleToNotOperation.fromMap,
        ),
      ),
      operations: pulumi.decodeOptionalInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthzPolicyHttpRuleToOperation.fromMap,
        ),
      ),
    );
  }
}
