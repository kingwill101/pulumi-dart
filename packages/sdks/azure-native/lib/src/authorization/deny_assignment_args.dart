// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deny_assignment_permission.dart';
import 'deny_assignment_principal.dart';

/// {@template pulumi_authorization_deny_assignment_args_doc}
/// The set of arguments for DenyAssignment.
/// {@endtemplate}
/// {@macro pulumi_authorization_deny_assignment_args_doc}
class const DenyAssignmentArgs({
  /// The conditions on the deny assignment. This limits the resources it can be assigned to. e.g.: @Resource[Microsoft.Storage/storageAccounts/blobServices/containers:ContainerName] StringEqualsIgnoreCase 'foo_storage_container'
  final pulumi.Input<String?>? condition,

  /// Version of the condition.
  final pulumi.Input<String?>? conditionVersion,

  /// The effect of the deny assignment. 'enforced' blocks access, 'audit' logs without blocking.
  final pulumi.Input<dynamic>? denyAssignmentEffect,

  /// The ID of the deny assignment to get.
  final pulumi.Input<String?>? denyAssignmentId,

  /// The display name of the deny assignment.
  final pulumi.Input<String?>? denyAssignmentName,

  /// The description of the deny assignment.
  final pulumi.Input<String?>? description,

  /// Determines if the deny assignment applies to child scopes. Default value is false.
  final pulumi.Input<bool?>? doNotApplyToChildScopes,

  /// Array of principals to which the deny assignment does not apply.
  final pulumi.Input<List<DenyAssignmentPrincipal>?>? excludePrincipals,

  /// Specifies whether this deny assignment was created by Azure and cannot be edited or deleted.
  final pulumi.Input<bool?>? isSystemProtected,

  /// An array of permissions that are denied by the deny assignment.
  final pulumi.Input<List<DenyAssignmentPermission>?>? permissions,

  /// Array of principals to which the deny assignment applies.
  final pulumi.Input<List<DenyAssignmentPrincipal>?>? principals,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'conditionVersion': ?conditionVersion,
      'denyAssignmentEffect': ?denyAssignmentEffect,
      'denyAssignmentId': ?denyAssignmentId,
      'denyAssignmentName': ?denyAssignmentName,
      'description': ?description,
      'doNotApplyToChildScopes': ?doNotApplyToChildScopes,
      'excludePrincipals':
          ?pulumi.Input.mapOptionalInputValue<
            List<DenyAssignmentPrincipal>,
            List<Map<String, dynamic>>
          >(
            excludePrincipals,
            (value) =>
                pulumi.Input.encodeList<
                  DenyAssignmentPrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isSystemProtected': ?isSystemProtected,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DenyAssignmentPermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  DenyAssignmentPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'principals':
          ?pulumi.Input.mapOptionalInputValue<
            List<DenyAssignmentPrincipal>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) =>
                pulumi.Input.encodeList<
                  DenyAssignmentPrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scope': scope,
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
      denyAssignmentEffect: pulumi.decodeOptionalInput(
        map['denyAssignmentEffect'],
        (value) => value,
      ),
      denyAssignmentId: pulumi.decodeOptionalInput(
        map['denyAssignmentId'],
        pulumi.decodeString,
      ),
      denyAssignmentName: pulumi.decodeOptionalInput(
        map['denyAssignmentName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      doNotApplyToChildScopes: pulumi.decodeOptionalInput(
        map['doNotApplyToChildScopes'],
        pulumi.decodeBool,
      ),
      excludePrincipals: pulumi.decodeOptionalInput(
        map['excludePrincipals'],
        (value) =>
            pulumi.decodeObjectList(value, DenyAssignmentPrincipal.fromMap),
      ),
      isSystemProtected: pulumi.decodeOptionalInput(
        map['isSystemProtected'],
        pulumi.decodeBool,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) =>
            pulumi.decodeObjectList(value, DenyAssignmentPermission.fromMap),
      ),
      principals: pulumi.decodeOptionalInput(
        map['principals'],
        (value) =>
            pulumi.decodeObjectList(value, DenyAssignmentPrincipal.fromMap),
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
