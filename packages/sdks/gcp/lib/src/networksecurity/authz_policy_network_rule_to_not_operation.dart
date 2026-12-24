// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_network_rule_to_not_operation_sni.dart';

class const AuthzPolicyNetworkRuleToNotOperation({
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyNetworkRuleToNotOperationSni>?>? snis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'snis':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyNetworkRuleToNotOperationSni>,
            List<Map<String, dynamic>>
          >(
            snis,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyNetworkRuleToNotOperationSni,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snis: pulumi.decodeOptionalInput(
        map['snis'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthzPolicyNetworkRuleToNotOperationSni.fromMap,
        ),
      ),
    );
  }
}
