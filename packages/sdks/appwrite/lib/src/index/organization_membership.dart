import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_membership_args.dart';
import 'organization_membership_state.dart';

class OrganizationMembership extends pulumi.CustomResource {
  /// Whether the member has joined the organization. Always true for a membership created by this resource; an imported membership may still be a pending invitation, which the member accepts from the email Appwrite sent them.
  late final pulumi.Output<bool> confirm;

  /// The membership creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The email address of the member. Appwrite adds the account with this address, or creates one if there is none. Appwrite matches it in lowercase. Not read back: a later change to the account's address shows in user_email, not here. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> email;

  /// When the member joined the organization, in ISO 8601 format. Empty for a pending invitation.
  late final pulumi.Output<String> joinedAt;

  /// The name to give the account Appwrite creates when email matches none. Ignored when the account already exists. Defaults to the email address. Changing this forces a new resource to be created.
  late final pulumi.Output<String> name;

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> organizationId;

  /// The member's roles in the organization, such as owner, developer, editor, analyst or billing. Granting owner needs an organization API key an owner created. Order does not matter. Updated in place.
  late final pulumi.Output<List<String>> roles;

  /// The membership last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The member's current email address.
  late final pulumi.Output<String> userEmail;

  /// The ID of an existing Appwrite account to add to the organization. When the member is given by email instead, this is the ID of the account Appwrite matched or created. Changing this forces a new resource to be created.
  late final pulumi.Output<String> userId;

  /// The member's current name.
  late final pulumi.Output<String> userName;

  /// Creates a new [OrganizationMembership].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [OrganizationMembership]. {@macro pulumi_index_organization_membership_organization_membership_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  OrganizationMembership(
    String name, {
    OrganizationMembershipArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/organizationMembership:OrganizationMembership',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    confirm = registerOutput<bool>('confirm');
    createdAt = registerOutput<String>('createdAt');
    email = registerOutput<String?>('email');
    joinedAt = registerOutput<String>('joinedAt');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    roles = registerOutput<List<String>>(
      'roles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
    userEmail = registerOutput<String>('userEmail');
    userId = registerOutput<String>('userId');
    userName = registerOutput<String>('userName');
  }

  /// Gets an existing [OrganizationMembership] resource's state with the given [name] and [id].
  static OrganizationMembership get(
    String name,
    pulumi.Input<String> id, {
    OrganizationMembershipState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return OrganizationMembership._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  OrganizationMembership._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/organizationMembership:OrganizationMembership',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    confirm = registerOutput<bool>('confirm');
    createdAt = registerOutput<String>('createdAt');
    email = registerOutput<String?>('email');
    joinedAt = registerOutput<String>('joinedAt');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    roles = registerOutput<List<String>>(
      'roles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
    userEmail = registerOutput<String>('userEmail');
    userId = registerOutput<String>('userId');
    userName = registerOutput<String>('userName');
  }

  /// Creates a typed reference to an existing [OrganizationMembership] resource.
  OrganizationMembership.reference(String urn)
    : super(
        'appwrite:index/organizationMembership:OrganizationMembership',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    confirm = registerOutput<bool>('confirm');
    createdAt = registerOutput<String>('createdAt');
    email = registerOutput<String?>('email');
    joinedAt = registerOutput<String>('joinedAt');
    name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    roles = registerOutput<List<String>>(
      'roles',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
    userEmail = registerOutput<String>('userEmail');
    userId = registerOutput<String>('userId');
    userName = registerOutput<String>('userName');
  }
}
