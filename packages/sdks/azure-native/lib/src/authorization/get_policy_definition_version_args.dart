// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_policy_definition_version_args_doc}
/// Arguments for getPolicyDefinitionVersion.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_policy_definition_version_args_doc}
class const GetPolicyDefinitionVersionArgs({
  /// The name of the policy definition.
  required final pulumi.Input<String> policyDefinitionName,

  /// The policy definition version.  The format is x.y.z where x is the major version number, y is the minor version number, and z is the patch number
  required final pulumi.Input<String> policyDefinitionVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyDefinitionName': policyDefinitionName,
      'policyDefinitionVersion': policyDefinitionVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyDefinitionName: pulumi.decodeInput(
        map['policyDefinitionName'],
        pulumi.decodeString,
      ),
      policyDefinitionVersion: pulumi.decodeInput(
        map['policyDefinitionVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
