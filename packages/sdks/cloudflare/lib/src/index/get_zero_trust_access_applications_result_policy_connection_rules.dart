// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_policy_connection_rules_ssh.dart';

class const GetZeroTrustAccessApplicationsResultPolicyConnectionRules({
  /// The SSH-specific rules that define how users may connect to the targets secured by your application.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultPolicyConnectionRulesSsh
  >
  ssh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ssh':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultPolicyConnectionRulesSsh,
            Map<String, dynamic>
          >(ssh, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ssh: pulumi.decodeObjectInput(
        map['ssh'],
        GetZeroTrustAccessApplicationsResultPolicyConnectionRulesSsh.fromMap,
      ),
    );
  }
}
