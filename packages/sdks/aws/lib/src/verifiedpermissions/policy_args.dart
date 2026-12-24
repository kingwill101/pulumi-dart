// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_definition.dart';

/// {@template pulumi_verifiedpermissions_policy_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_verifiedpermissions_policy_policy_args_doc}
class const PolicyArgs({
  /// Definition of the policy. See Definition below.
  required final pulumi.Input<PolicyDefinition> definition,

  /// Policy Store ID of the policy store.
  required final pulumi.Input<String> policyStoreId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          pulumi.Input.mapInputValue<PolicyDefinition, Map<String, dynamic>>(
            definition,
            (value) => value.toMap(),
          ),
      'policyStoreId': policyStoreId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeObjectInput(
        map['definition'],
        PolicyDefinition.fromMap,
      ),
      policyStoreId: pulumi.decodeInput(
        map['policyStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
