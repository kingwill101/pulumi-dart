// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_app_role_application_app_role_args_doc}
/// The set of arguments for ApplicationAppRole.
/// {@endtemplate}
/// {@macro pulumi_index_application_app_role_application_app_role_args_doc}
class const ApplicationAppRoleArgs({
  /// A set of values to specify whether this app role definition can be assigned to users and groups by setting to `User`, or to other applications by setting to `Application`, or to both.
  required final pulumi.Input<List<String>> allowedMemberTypes,

  /// The resource ID of the application registration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationId,

  /// Description of the app role that appears when the role is being assigned, and if the role functions as an application permissions, during the consent experiences.
  required final pulumi.Input<String> description,

  /// Display name for the app role that appears during app role assignment and in consent experiences.
  required final pulumi.Input<String> displayName,

  /// The unique identifier of the app role. Must be a valid UUID. Changing this forces a new resource to be created.
  ///
  /// &gt; **Tip** Use the `randomUuid` resource to generate UUIDs and save them to state for app roles within your Terraform configuration
  required final pulumi.Input<String> roleId,

  /// The value that is used for the `roles` claim in ID tokens and OAuth 2.0 access tokens that are authenticating an assigned service or user principal.
  ///
  /// &gt; **Roles and Permission Scopes** In Azure Active Directory, application roles and permission scopes exported by an application share the same namespace and cannot contain duplicate values.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedMemberTypes': allowedMemberTypes,
      'applicationId': applicationId,
      'description': description,
      'displayName': displayName,
      'roleId': roleId,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedMemberTypes: pulumi.decodeInput(
        map['allowedMemberTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
