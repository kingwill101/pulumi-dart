// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_organization_member_entity_access_args_doc}
/// The set of arguments for OrganizationMemberEntityAccess.
/// {@endtemplate}
/// {@macro pulumi_index_organization_member_entity_access_args_doc}
class const OrganizationMemberEntityAccessArgs({
  /// The name of the entity: `{project}/{stack}` for a stack, `{project}/{environment}` for an environment, or the account name for an Insights account.
  required final pulumi.Input<String> entityName,

  /// The kind of entity to grant access to. One of `stack`, `environment` or `insightsAccount`.
  required final pulumi.Input<String> entityType,

  /// The Pulumi Cloud organization name.
  required final pulumi.Input<String> organizationName,

  /// The built-in permission set to grant, for example `stack-read`, `stack-write`, `stack-admin`, `environment-read`, `environment-open`, `environment-write`, `environment-admin`, `insights-account-read`, `insights-account-write` or `insights-account-admin`. Exactly one of `permission` and `permissionSetId` must be set.
  final pulumi.Input<String?>? permission,

  /// The ID of a custom permission set to grant. Exactly one of `permission` and `permissionSetId` must be set.
  final pulumi.Input<String?>? permissionSetId,

  /// The Pulumi Cloud username of the organization member. For a service principal, use its login, the `login` output of a `ServicePrincipal` resource.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityName': entityName,
      'entityType': entityType,
      'organizationName': organizationName,
      'permission': ?permission,
      'permissionSetId': ?permissionSetId,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityName: pulumi.decodeInput(map['entityName'], pulumi.decodeString),
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      permission: pulumi.decodeOptionalInput(
        map['permission'],
        pulumi.decodeString,
      ),
      permissionSetId: pulumi.decodeOptionalInput(
        map['permissionSetId'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
