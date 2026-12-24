// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_network_rule_to_not_operation.dart';
import 'authz_policy_network_rule_to_operation.dart';

class const AuthzPolicyNetworkRuleTo({
  /// Describes properties of one or more targets of a request. At least one of operations or notOperations must be specified. Limited to 1 operation.
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyNetworkRuleToNotOperation>?>?
  notOperations,

  /// Describes properties of one or more targets of a request. At least one of operations or notOperations must be specified. Limited to 1 operation.
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyNetworkRuleToOperation>?>? operations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notOperations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyNetworkRuleToNotOperation>,
            List<Map<String, dynamic>>
          >(
            notOperations,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyNetworkRuleToNotOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyNetworkRuleToOperation>,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyNetworkRuleToOperation,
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
          AuthzPolicyNetworkRuleToNotOperation.fromMap,
        ),
      ),
      operations: pulumi.decodeOptionalInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthzPolicyNetworkRuleToOperation.fromMap,
        ),
      ),
    );
  }
}
