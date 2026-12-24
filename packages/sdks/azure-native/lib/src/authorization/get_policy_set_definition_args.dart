// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_policy_set_definition_args_doc}
/// Arguments for getPolicySetDefinition.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_policy_set_definition_args_doc}
class const GetPolicySetDefinitionArgs({
  /// Comma-separated list of additional properties to be included in the response. Supported values are 'LatestDefinitionVersion, EffectiveDefinitionVersion'.
  final pulumi.Input<String?>? expand,

  /// The name of the policy set definition to get.
  required final pulumi.Input<String> policySetDefinitionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'policySetDefinitionName': policySetDefinitionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      policySetDefinitionName: pulumi.decodeInput(
        map['policySetDefinitionName'],
        pulumi.decodeString,
      ),
    );
  }
}
