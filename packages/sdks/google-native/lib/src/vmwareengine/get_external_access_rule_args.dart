// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwareengine_v1_get_external_access_rule_args_doc}
/// Arguments for getExternalAccessRule.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_v1_get_external_access_rule_args_doc}
class const GetExternalAccessRuleArgs({
  required final pulumi.Input<String> externalAccessRuleId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> networkPolicyId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalAccessRuleId': externalAccessRuleId,
      'location': location,
      'networkPolicyId': networkPolicyId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalAccessRuleId: pulumi.decodeInput(
        map['externalAccessRuleId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      networkPolicyId: pulumi.decodeInput(
        map['networkPolicyId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
