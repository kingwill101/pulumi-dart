// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policy_get_policy_set_definition_get_policy_set_definition_args_doc}
/// Arguments for getPolicySetDefinition.
/// {@endtemplate}
/// {@macro pulumi_policy_get_policy_set_definition_get_policy_set_definition_args_doc}
class const GetPolicySetDefinitionArgs({
  /// Specifies the display name of the Policy Set Definition. Conflicts with `name`.
  ///
  /// **NOTE** As `displayName` is not unique errors may occur when there are multiple policy set definitions with same display name.
  final pulumi.Input<String?>? displayName,

  /// Only retrieve Policy Set Definitions from this Management Group.
  final pulumi.Input<String?>? managementGroupName,

  /// Specifies the name of the Policy Set Definition. Conflicts with `displayName`.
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
