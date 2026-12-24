// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_role_api_args_doc}
/// The set of arguments for Role.
/// {@endtemplate}
/// {@macro pulumi_api_role_api_args_doc}
class const RoleApiArgs({
  /// Also create an associated policy and role binding alongside the role
  final pulumi.Input<bool?>? createPolicyAndRole,

  /// A human-readable description of the permission descriptor.
  final pulumi.Input<String?>? description,

  /// The detailed permission descriptor tree.
  final pulumi.Input<dynamic>? details,

  /// The name of the permission descriptor.
  final pulumi.Input<String?>? name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The resource type this permission descriptor applies to.
  final pulumi.Input<String?>? resourceType,

  /// The role identifier
  final pulumi.Input<String?>? roleID,

  /// The UX purpose of this permission descriptor (e.g. role, policy, set).
  final pulumi.Input<String?>? uxPurpose,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createPolicyAndRole': ?createPolicyAndRole,
      'description': ?description,
      'details': ?details,
      'name': ?name,
      'orgName': orgName,
      'resourceType': ?resourceType,
      'roleID': ?roleID,
      'uxPurpose': ?uxPurpose,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createPolicyAndRole: pulumi.decodeOptionalInput(
        map['createPolicyAndRole'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptionalInput(map['details'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      roleID: pulumi.decodeOptionalInput(map['roleID'], pulumi.decodeString),
      uxPurpose: pulumi.decodeOptionalInput(
        map['uxPurpose'],
        pulumi.decodeString,
      ),
    );
  }
}
