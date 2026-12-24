// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_policy_connection_rules_rdp.dart';

class const AccessPolicyConnectionRules({
  /// The RDP-specific rules that define clipboard behavior for RDP connections.
  final pulumi.Input<AccessPolicyConnectionRulesRdp?>? rdp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rdp':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPolicyConnectionRulesRdp,
            Map<String, dynamic>
          >(rdp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rdp: pulumi.decodeOptionalObjectInput(
        map['rdp'],
        AccessPolicyConnectionRulesRdp.fromMap,
      ),
    );
  }
}
