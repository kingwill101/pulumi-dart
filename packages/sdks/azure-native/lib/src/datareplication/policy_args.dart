// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_model_properties.dart';

/// {@template pulumi_datareplication_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_datareplication_policy_args_doc}
class const PolicyArgs({
  /// The policy name.
  final pulumi.Input<String?>? policyName,

  /// Policy model properties.
  required final pulumi.Input<PolicyModelProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The vault name.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyName': ?policyName,
      'properties':
          pulumi.Input.mapInputValue<
            PolicyModelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        PolicyModelProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
