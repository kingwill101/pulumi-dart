// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_network_rule_to_operation_sni.dart';

class const AuthzPolicyNetworkRuleToOperation({
  /// Structure is documented below.
  final pulumi.Input<List<AuthzPolicyNetworkRuleToOperationSni>?>? snis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'snis':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthzPolicyNetworkRuleToOperationSni>,
            List<Map<String, dynamic>>
          >(
            snis,
            (value) =>
                pulumi.Input.encodeList<
                  AuthzPolicyNetworkRuleToOperationSni,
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
          AuthzPolicyNetworkRuleToOperationSni.fromMap,
        ),
      ),
    );
  }
}
