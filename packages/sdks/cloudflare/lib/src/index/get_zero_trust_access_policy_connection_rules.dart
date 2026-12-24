// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_policy_connection_rules_rdp.dart';

class const GetZeroTrustAccessPolicyConnectionRules({
  /// The RDP-specific rules that define clipboard behavior for RDP connections.
  required final pulumi.Input<GetZeroTrustAccessPolicyConnectionRulesRdp> rdp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rdp':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessPolicyConnectionRulesRdp,
            Map<String, dynamic>
          >(rdp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rdp: pulumi.decodeObjectInput(
        map['rdp'],
        GetZeroTrustAccessPolicyConnectionRulesRdp.fromMap,
      ),
    );
  }
}
