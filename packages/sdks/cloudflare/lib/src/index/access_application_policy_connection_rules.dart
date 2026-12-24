// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_application_policy_connection_rules_rdp.dart';
import 'access_application_policy_connection_rules_ssh.dart';

class const AccessApplicationPolicyConnectionRules({
  /// The RDP-specific rules that define clipboard behavior for RDP connections.
  final pulumi.Input<AccessApplicationPolicyConnectionRulesRdp?>? rdp,

  /// The SSH-specific rules that define how users may connect to the targets secured by your application.
  final pulumi.Input<AccessApplicationPolicyConnectionRulesSsh?>? ssh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rdp':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyConnectionRulesRdp,
            Map<String, dynamic>
          >(rdp, (value) => value.toMap()),
      'ssh':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyConnectionRulesSsh,
            Map<String, dynamic>
          >(ssh, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rdp: pulumi.decodeOptionalObjectInput(
        map['rdp'],
        AccessApplicationPolicyConnectionRulesRdp.fromMap,
      ),
      ssh: pulumi.decodeOptionalObjectInput(
        map['ssh'],
        AccessApplicationPolicyConnectionRulesSsh.fromMap,
      ),
    );
  }
}
