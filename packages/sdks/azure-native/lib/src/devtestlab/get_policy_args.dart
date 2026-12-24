// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devtestlab_get_policy_args_doc}
/// Arguments for getPolicy.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_get_policy_args_doc}
class const GetPolicyArgs({
  /// Specify the $expand query. Example: 'properties($select=description)'
  final pulumi.Input<String?>? expand,

  /// labs
  required final pulumi.Input<String> labName,

  /// The name of the Policy
  required final pulumi.Input<String> name,

  /// policysets
  required final pulumi.Input<String> policySetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'labName': labName,
      'name': name,
      'policySetName': policySetName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policySetName: pulumi.decodeInput(
        map['policySetName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
