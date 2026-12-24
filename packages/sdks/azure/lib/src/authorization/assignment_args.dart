// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_assignment_assignment_args_doc}
/// The set of arguments for Assignment.
/// {@endtemplate}
/// {@macro pulumi_authorization_assignment_assignment_args_doc}
class const AssignmentArgs({
  /// The condition that limits the resources that the role can be assigned to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? condition,

  /// The version of the condition. Possible values are `1.0` or `2.0`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `condition` is required when `conditionVersion` is set.
  final pulumi.Input<String?>? conditionVersion,

  /// The delegated Azure Resource Id which contains a Managed Identity. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This field is only used in cross tenant scenarios.
  final pulumi.Input<String?>? delegatedManagedIdentityResourceId,

  /// The description for this Role Assignment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? description,

  /// A unique UUID/GUID for this Role Assignment - one will be generated if not specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Principal (User, Group or Service Principal) to assign the Role Definition to. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The Principal ID is also known as the Object ID (i.e. not the "Application ID" for applications).
  required final pulumi.Input<String> principalId,

  /// The type of the `principalId`. Possible values are `User`, `Group` and `ServicePrincipal`. Changing this forces a new resource to be created. It is necessary to explicitly set this attribute when creating role assignments if the principal creating the assignment is constrained by ABAC rules that filters on the PrincipalType attribute.
  final pulumi.Input<String?>? principalType,

  /// The Scoped-ID of the Role Definition. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? roleDefinitionId,

  /// The name of a built-in Role. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Either `roleDefinitionId` or `roleDefinitionName` must be set.
  final pulumi.Input<String?>? roleDefinitionName,

  /// The scope at which the Role Assignment applies to, such as `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333`, `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup`, or `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup/providers/Microsoft.Compute/virtualMachines/myVM`, or `/providers/Microsoft.Management/managementGroups/myMG`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> scope,

  /// If the `principalId` is a newly provisioned `Service Principal` set this value to `true` to skip the `Azure Active Directory` check which may fail due to replication lag. This argument is only valid if the `principalId` is a `Service Principal` identity. Defaults to `false`.
  ///
  /// &gt; **Note:** If it is not a `Service Principal` identity it will cause the role assignment to fail.
  final pulumi.Input<bool?>? skipServicePrincipalAadCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'conditionVersion': ?conditionVersion,
      'delegatedManagedIdentityResourceId': ?delegatedManagedIdentityResourceId,
      'description': ?description,
      'name': ?name,
      'principalId': principalId,
      'principalType': ?principalType,
      'roleDefinitionId': ?roleDefinitionId,
      'roleDefinitionName': ?roleDefinitionName,
      'scope': scope,
      'skipServicePrincipalAadCheck': ?skipServicePrincipalAadCheck,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      conditionVersion: pulumi.decodeOptionalInput(
        map['conditionVersion'],
        pulumi.decodeString,
      ),
      delegatedManagedIdentityResourceId: pulumi.decodeOptionalInput(
        map['delegatedManagedIdentityResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalType: pulumi.decodeOptionalInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptionalInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      roleDefinitionName: pulumi.decodeOptionalInput(
        map['roleDefinitionName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      skipServicePrincipalAadCheck: pulumi.decodeOptionalInput(
        map['skipServicePrincipalAadCheck'],
        pulumi.decodeBool,
      ),
    );
  }
}
