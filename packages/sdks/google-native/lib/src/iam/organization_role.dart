import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_role_args.dart';

/// Creates a new custom Role.
class OrganizationRole extends pulumi.CustomResource {
  /// The current deleted state of the role. This field is read only. It will be ignored in calls to CreateRole and UpdateRole.
  late final pulumi.Output<bool> deleted;

  /// Optional. A human-readable description for the role.
  late final pulumi.Output<String> description;

  /// Used to perform a consistent read-modify-write.
  late final pulumi.Output<String> etag;

  /// The names of the permissions this role grants when bound in an IAM policy.
  late final pulumi.Output<List<String>> includedPermissions;

  /// The name of the role. When `Role` is used in `CreateRole`, the role name must not be set. When `Role` is used in output and other input such as `UpdateRole`, the role name is the complete path. For example, `roles/logging.viewer` for predefined roles, `organizations/{ORGANIZATION_ID}/roles/my-role` for organization-level custom roles, and `projects/{PROJECT_ID}/roles/my-role` for project-level custom roles.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> organizationId;

  /// The current launch stage of the role. If the `ALPHA` launch stage has been selected for a role, the `stage` field will not be included in the returned definition for the role.
  late final pulumi.Output<String> stage;

  /// Optional. A human-readable title for the role. Typically this is limited to 100 UTF-8 bytes.
  late final pulumi.Output<String> title;

  /// Creates a new [OrganizationRole].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [OrganizationRole]. {@macro pulumi_iam_v1_organization_role_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  OrganizationRole(
    String name, {
    OrganizationRoleArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:iam/v1:OrganizationRole',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['organizationId'],
         ).merge(options),
       ) {
    deleted = registerOutput<bool>('deleted');
    description = registerOutput<String>('description');
    etag = registerOutput<String>('etag');
    includedPermissions = registerOutput<List<String>>(
      'includedPermissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    stage = registerOutput<String>('stage');
    title = registerOutput<String>('title');
  }

  /// Creates a typed reference to an existing [OrganizationRole] resource.
  OrganizationRole.reference(String urn)
    : super(
        'google-native:iam/v1:OrganizationRole',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    deleted = registerOutput<bool>('deleted');
    description = registerOutput<String>('description');
    etag = registerOutput<String>('etag');
    includedPermissions = registerOutput<List<String>>(
      'includedPermissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    stage = registerOutput<String>('stage');
    title = registerOutput<String>('title');
  }
}
