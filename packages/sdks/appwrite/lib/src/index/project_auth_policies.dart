import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_auth_policies_args.dart';
import 'project_auth_policies_membership_privacy.dart';
import 'project_auth_policies_mfa_factors.dart';
import 'project_auth_policies_password_pwned.dart';
import 'project_auth_policies_password_rotation.dart';
import 'project_auth_policies_password_strength.dart';
import 'project_auth_policies_state.dart';

class ProjectAuthPolicies extends pulumi.CustomResource {
  /// Whether signing up or changing email address is refused for an aliased address, such as one with a `+` suffix. Defaults to `false`.
  late final pulumi.Output<bool> denyAliasedEmail;

  /// Whether signing up or changing email address is restricted to corporate addresses, refusing addresses at free or disposable email domains. Despite the name, which follows Appwrite's policy ID, it is non-corporate addresses that are denied. Defaults to `false`.
  late final pulumi.Output<bool> denyCorporateEmail;

  /// Whether signing up or changing email address is refused for an address at a known disposable email domain. Defaults to `false`.
  late final pulumi.Output<bool> denyDisposableEmail;

  /// Whether signing up or changing email address is refused for an address at a free email provider such as Gmail or Yahoo. Defaults to `false`.
  late final pulumi.Output<bool> denyFreeEmail;

  /// Whether guests, realtime connections without a signed-in user, are refused when they subscribe to a channel. A guest can still connect and sign in over the connection, and subscribe once it has. Requires Appwrite 2.7.0 or later; against an older server, `true` fails to apply. Defaults to `false`.
  late final pulumi.Output<bool> denyRealtimeGuests;

  /// Which details of a team member the other members of the team can see. Leaving it out sets every field to its default.
  late final pulumi.Output<ProjectAuthPoliciesMembershipPrivacy>
  membershipPrivacy;

  /// Which factors users can complete an MFA challenge with. Recovery codes always remain available. Leaving it out sets every field to its default.
  late final pulumi.Output<ProjectAuthPoliciesMfaFactors> mfaFactors;

  /// The relying party ID passkeys are bound to: the domain of your application, such as `example.com`, or `localhost` for local development. Passkeys work on the project's web platforms on that domain or its subdomains. Appwrite refuses to change it, or to unset it, while any user has a passkey, so changing it then fails, and so does destroying this resource. Requires Appwrite 2.4.0 or later; against an older server, any value other than the default fails to apply. Defaults to `""`, which leaves it unset.
  late final pulumi.Output<String> passkeyRpId;

  /// Whether a new password is rejected when it is one of the 10,000 most common passwords. Existing passwords stay valid. Defaults to `false`.
  late final pulumi.Output<bool> passwordDictionary;

  /// How many of a user's previous passwords they cannot reuse, from 1 to 20, or `0` to keep no history. Passwords are only recorded while the history is kept, so turning it on does not cover passwords set before. Defaults to `0`.
  late final pulumi.Output<int> passwordHistory;

  /// Whether a new password is rejected when it contains the user's ID, name, email address or phone number. Existing passwords stay valid. Defaults to `false`.
  late final pulumi.Output<bool> passwordPersonalData;

  /// Checks passwords against the Have I Been Pwned breach database. Only the first five characters of the password's hash are sent to it. Requires Appwrite 2.3.0 or later; against an older server, any value other than the defaults fails to apply. Leaving it out sets every field to its default.
  late final pulumi.Output<ProjectAuthPoliciesPasswordPwned> passwordPwned;

  /// Makes users reset a password that has grown too old. Requires Appwrite 2.5.0 or later; against an older server, any value other than the defaults fails to apply. Leaving it out sets every field to its default.
  late final pulumi.Output<ProjectAuthPoliciesPasswordRotation>
  passwordRotation;

  /// What a new password must contain. Leaving it out sets every field to its default.
  late final pulumi.Output<ProjectAuthPoliciesPasswordStrength>
  passwordStrength;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Whether a user is emailed when a new session is created for them. The first session after signing up does not send one. Defaults to `false`.
  late final pulumi.Output<bool> sessionAlert;

  /// How long a session lasts, in seconds, from 60 to 31536000 (one year). Defaults to `31536000`.
  late final pulumi.Output<int> sessionDuration;

  /// Whether changing a user's password ends their existing sessions. Defaults to `true`.
  late final pulumi.Output<bool> sessionInvalidation;

  /// The most sessions a user can have at once, from 1 to 100. Creating one more deletes the oldest. Defaults to `10`.
  late final pulumi.Output<int> sessionLimit;

  /// The most users the project can have, from 1 to 10000, or `0` for no limit. Reaching it stops new sign-ups; existing users are not affected. Defaults to `0`.
  late final pulumi.Output<int> userLimit;

  /// Creates a new [ProjectAuthPolicies].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectAuthPolicies]. {@macro pulumi_index_project_auth_policies_project_auth_policies_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectAuthPolicies(
    String name, {
    ProjectAuthPoliciesArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectAuthPolicies:ProjectAuthPolicies',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    denyAliasedEmail = registerOutput<bool>('denyAliasedEmail');
    denyCorporateEmail = registerOutput<bool>('denyCorporateEmail');
    denyDisposableEmail = registerOutput<bool>('denyDisposableEmail');
    denyFreeEmail = registerOutput<bool>('denyFreeEmail');
    denyRealtimeGuests = registerOutput<bool>('denyRealtimeGuests');
    membershipPrivacy = registerOutput<ProjectAuthPoliciesMembershipPrivacy>(
      'membershipPrivacy',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesMembershipPrivacy.fromMap,
      ),
    );
    mfaFactors = registerOutput<ProjectAuthPoliciesMfaFactors>(
      'mfaFactors',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesMfaFactors.fromMap,
      ),
    );
    passkeyRpId = registerOutput<String>('passkeyRpId');
    passwordDictionary = registerOutput<bool>('passwordDictionary');
    passwordHistory = registerOutput<int>('passwordHistory');
    passwordPersonalData = registerOutput<bool>('passwordPersonalData');
    passwordPwned = registerOutput<ProjectAuthPoliciesPasswordPwned>(
      'passwordPwned',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesPasswordPwned.fromMap,
      ),
    );
    passwordRotation = registerOutput<ProjectAuthPoliciesPasswordRotation>(
      'passwordRotation',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesPasswordRotation.fromMap,
      ),
    );
    passwordStrength = registerOutput<ProjectAuthPoliciesPasswordStrength>(
      'passwordStrength',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesPasswordStrength.fromMap,
      ),
    );
    projectId = registerOutput<String>('projectId');
    sessionAlert = registerOutput<bool>('sessionAlert');
    sessionDuration = registerOutput<int>('sessionDuration');
    sessionInvalidation = registerOutput<bool>('sessionInvalidation');
    sessionLimit = registerOutput<int>('sessionLimit');
    userLimit = registerOutput<int>('userLimit');
  }

  /// Gets an existing [ProjectAuthPolicies] resource's state with the given [name] and [id].
  static ProjectAuthPolicies get(
    String name,
    pulumi.Input<String> id, {
    ProjectAuthPoliciesState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectAuthPolicies._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectAuthPolicies._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectAuthPolicies:ProjectAuthPolicies',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    denyAliasedEmail = registerOutput<bool>('denyAliasedEmail');
    denyCorporateEmail = registerOutput<bool>('denyCorporateEmail');
    denyDisposableEmail = registerOutput<bool>('denyDisposableEmail');
    denyFreeEmail = registerOutput<bool>('denyFreeEmail');
    denyRealtimeGuests = registerOutput<bool>('denyRealtimeGuests');
    membershipPrivacy = registerOutput<ProjectAuthPoliciesMembershipPrivacy>(
      'membershipPrivacy',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesMembershipPrivacy.fromMap,
      ),
    );
    mfaFactors = registerOutput<ProjectAuthPoliciesMfaFactors>(
      'mfaFactors',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesMfaFactors.fromMap,
      ),
    );
    passkeyRpId = registerOutput<String>('passkeyRpId');
    passwordDictionary = registerOutput<bool>('passwordDictionary');
    passwordHistory = registerOutput<int>('passwordHistory');
    passwordPersonalData = registerOutput<bool>('passwordPersonalData');
    passwordPwned = registerOutput<ProjectAuthPoliciesPasswordPwned>(
      'passwordPwned',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesPasswordPwned.fromMap,
      ),
    );
    passwordRotation = registerOutput<ProjectAuthPoliciesPasswordRotation>(
      'passwordRotation',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesPasswordRotation.fromMap,
      ),
    );
    passwordStrength = registerOutput<ProjectAuthPoliciesPasswordStrength>(
      'passwordStrength',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesPasswordStrength.fromMap,
      ),
    );
    projectId = registerOutput<String>('projectId');
    sessionAlert = registerOutput<bool>('sessionAlert');
    sessionDuration = registerOutput<int>('sessionDuration');
    sessionInvalidation = registerOutput<bool>('sessionInvalidation');
    sessionLimit = registerOutput<int>('sessionLimit');
    userLimit = registerOutput<int>('userLimit');
  }

  /// Creates a typed reference to an existing [ProjectAuthPolicies] resource.
  ProjectAuthPolicies.reference(String urn)
    : super(
        'appwrite:index/projectAuthPolicies:ProjectAuthPolicies',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    denyAliasedEmail = registerOutput<bool>('denyAliasedEmail');
    denyCorporateEmail = registerOutput<bool>('denyCorporateEmail');
    denyDisposableEmail = registerOutput<bool>('denyDisposableEmail');
    denyFreeEmail = registerOutput<bool>('denyFreeEmail');
    denyRealtimeGuests = registerOutput<bool>('denyRealtimeGuests');
    membershipPrivacy = registerOutput<ProjectAuthPoliciesMembershipPrivacy>(
      'membershipPrivacy',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesMembershipPrivacy.fromMap,
      ),
    );
    mfaFactors = registerOutput<ProjectAuthPoliciesMfaFactors>(
      'mfaFactors',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesMfaFactors.fromMap,
      ),
    );
    passkeyRpId = registerOutput<String>('passkeyRpId');
    passwordDictionary = registerOutput<bool>('passwordDictionary');
    passwordHistory = registerOutput<int>('passwordHistory');
    passwordPersonalData = registerOutput<bool>('passwordPersonalData');
    passwordPwned = registerOutput<ProjectAuthPoliciesPasswordPwned>(
      'passwordPwned',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesPasswordPwned.fromMap,
      ),
    );
    passwordRotation = registerOutput<ProjectAuthPoliciesPasswordRotation>(
      'passwordRotation',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesPasswordRotation.fromMap,
      ),
    );
    passwordStrength = registerOutput<ProjectAuthPoliciesPasswordStrength>(
      'passwordStrength',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        ProjectAuthPoliciesPasswordStrength.fromMap,
      ),
    );
    projectId = registerOutput<String>('projectId');
    sessionAlert = registerOutput<bool>('sessionAlert');
    sessionDuration = registerOutput<int>('sessionDuration');
    sessionInvalidation = registerOutput<bool>('sessionInvalidation');
    sessionLimit = registerOutput<int>('sessionLimit');
    userLimit = registerOutput<int>('userLimit');
  }
}
