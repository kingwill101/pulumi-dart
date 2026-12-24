// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policy_get_policy_defintion_built_in_get_policy_defintion_built_in_args_doc}
/// Arguments for getPolicyDefintionBuiltIn.
/// {@endtemplate}
/// {@macro pulumi_policy_get_policy_defintion_built_in_get_policy_defintion_built_in_args_doc}
class const GetPolicyDefintionBuiltInArgs({
  /// Specifies the display name of the Policy Definition. Conflicts with `name`.
  ///
  /// &gt; **Note:** As `displayName` is not unique errors may occur when there are multiple policy definitions with same display name.
  final pulumi.Input<String?>? displayName,

  /// Only retrieve Policy Definitions from this Management Group.
  final pulumi.Input<String?>? managementGroupName,

  /// Specifies the name of the Policy Definition. Conflicts with `displayName`.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'managementGroupName': ?managementGroupName,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      managementGroupName: pulumi.decodeOptionalInput(
        map['managementGroupName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
