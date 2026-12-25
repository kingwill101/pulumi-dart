import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_auth_policies_membership_privacy.dart';
import 'project_auth_policies_mfa_factors.dart';
import 'project_auth_policies_password_pwned.dart';
import 'project_auth_policies_password_rotation.dart';
import 'project_auth_policies_password_strength.dart';

/// {@template pulumi_index_project_auth_policies_project_auth_policies_args_doc}
/// The set of arguments for ProjectAuthPolicies.
/// {@endtemplate}
/// {@macro pulumi_index_project_auth_policies_project_auth_policies_args_doc}
class const ProjectAuthPoliciesArgs({
  /// Whether signing up or changing email address is refused for an aliased address, such as one with a `+` suffix. Defaults to `false`.
  final pulumi.Input<bool?>? denyAliasedEmail,

  /// Whether signing up or changing email address is restricted to corporate addresses, refusing addresses at free or disposable email domains. Despite the name, which follows Appwrite's policy ID, it is non-corporate addresses that are denied. Defaults to `false`.
  final pulumi.Input<bool?>? denyCorporateEmail,

  /// Whether signing up or changing email address is refused for an address at a known disposable email domain. Defaults to `false`.
  final pulumi.Input<bool?>? denyDisposableEmail,

  /// Whether signing up or changing email address is refused for an address at a free email provider such as Gmail or Yahoo. Defaults to `false`.
  final pulumi.Input<bool?>? denyFreeEmail,

  /// Whether guests, realtime connections without a signed-in user, are refused when they subscribe to a channel. A guest can still connect and sign in over the connection, and subscribe once it has. Requires Appwrite 2.7.0 or later; against an older server, `true` fails to apply. Defaults to `false`.
  final pulumi.Input<bool?>? denyRealtimeGuests,

  /// Which details of a team member the other members of the team can see. Leaving it out sets every field to its default.
  final pulumi.Input<ProjectAuthPoliciesMembershipPrivacy?>? membershipPrivacy,

  /// Which factors users can complete an MFA challenge with. Recovery codes always remain available. Leaving it out sets every field to its default.
  final pulumi.Input<ProjectAuthPoliciesMfaFactors?>? mfaFactors,

  /// The relying party ID passkeys are bound to: the domain of your application, such as `example.com`, or `localhost` for local development. Passkeys work on the project's web platforms on that domain or its subdomains. Appwrite refuses to change it, or to unset it, while any user has a passkey, so changing it then fails, and so does destroying this resource. Requires Appwrite 2.4.0 or later; against an older server, any value other than the default fails to apply. Defaults to `""`, which leaves it unset.
  final pulumi.Input<String?>? passkeyRpId,

  /// Whether a new password is rejected when it is one of the 10,000 most common passwords. Existing passwords stay valid. Defaults to `false`.
  final pulumi.Input<bool?>? passwordDictionary,

  /// How many of a user's previous passwords they cannot reuse, from 1 to 20, or `0` to keep no history. Passwords are only recorded while the history is kept, so turning it on does not cover passwords set before. Defaults to `0`.
  final pulumi.Input<int?>? passwordHistory,

  /// Whether a new password is rejected when it contains the user's ID, name, email address or phone number. Existing passwords stay valid. Defaults to `false`.
  final pulumi.Input<bool?>? passwordPersonalData,

  /// Checks passwords against the Have I Been Pwned breach database. Only the first five characters of the password's hash are sent to it. Requires Appwrite 2.3.0 or later; against an older server, any value other than the defaults fails to apply. Leaving it out sets every field to its default.
  final pulumi.Input<ProjectAuthPoliciesPasswordPwned?>? passwordPwned,

  /// Makes users reset a password that has grown too old. Requires Appwrite 2.5.0 or later; against an older server, any value other than the defaults fails to apply. Leaving it out sets every field to its default.
  final pulumi.Input<ProjectAuthPoliciesPasswordRotation?>? passwordRotation,

  /// What a new password must contain. Leaving it out sets every field to its default.
  final pulumi.Input<ProjectAuthPoliciesPasswordStrength?>? passwordStrength,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Whether a user is emailed when a new session is created for them. The first session after signing up does not send one. Defaults to `false`.
  final pulumi.Input<bool?>? sessionAlert,

  /// How long a session lasts, in seconds, from 60 to 31536000 (one year). Defaults to `31536000`.
  final pulumi.Input<int?>? sessionDuration,

  /// Whether changing a user's password ends their existing sessions. Defaults to `true`.
  final pulumi.Input<bool?>? sessionInvalidation,

  /// The most sessions a user can have at once, from 1 to 100. Creating one more deletes the oldest. Defaults to `10`.
  final pulumi.Input<int?>? sessionLimit,

  /// The most users the project can have, from 1 to 10000, or `0` for no limit. Reaching it stops new sign-ups; existing users are not affected. Defaults to `0`.
  final pulumi.Input<int?>? userLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'denyAliasedEmail': ?denyAliasedEmail,
      'denyCorporateEmail': ?denyCorporateEmail,
      'denyDisposableEmail': ?denyDisposableEmail,
      'denyFreeEmail': ?denyFreeEmail,
      'denyRealtimeGuests': ?denyRealtimeGuests,
      'membershipPrivacy':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectAuthPoliciesMembershipPrivacy,
            Map<String, dynamic>
          >(membershipPrivacy, (value) => value.toMap()),
      'mfaFactors':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectAuthPoliciesMfaFactors,
            Map<String, dynamic>
          >(mfaFactors, (value) => value.toMap()),
      'passkeyRpId': ?passkeyRpId,
      'passwordDictionary': ?passwordDictionary,
      'passwordHistory': ?passwordHistory,
      'passwordPersonalData': ?passwordPersonalData,
      'passwordPwned':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectAuthPoliciesPasswordPwned,
            Map<String, dynamic>
          >(passwordPwned, (value) => value.toMap()),
      'passwordRotation':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectAuthPoliciesPasswordRotation,
            Map<String, dynamic>
          >(passwordRotation, (value) => value.toMap()),
      'passwordStrength':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectAuthPoliciesPasswordStrength,
            Map<String, dynamic>
          >(passwordStrength, (value) => value.toMap()),
      'projectId': ?projectId,
      'sessionAlert': ?sessionAlert,
      'sessionDuration': ?sessionDuration,
      'sessionInvalidation': ?sessionInvalidation,
      'sessionLimit': ?sessionLimit,
      'userLimit': ?userLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      denyAliasedEmail: pulumi.decodeOptionalInput(
        map['denyAliasedEmail'],
        pulumi.decodeBool,
      ),
      denyCorporateEmail: pulumi.decodeOptionalInput(
        map['denyCorporateEmail'],
        pulumi.decodeBool,
      ),
      denyDisposableEmail: pulumi.decodeOptionalInput(
        map['denyDisposableEmail'],
        pulumi.decodeBool,
      ),
      denyFreeEmail: pulumi.decodeOptionalInput(
        map['denyFreeEmail'],
        pulumi.decodeBool,
      ),
      denyRealtimeGuests: pulumi.decodeOptionalInput(
        map['denyRealtimeGuests'],
        pulumi.decodeBool,
      ),
      membershipPrivacy: pulumi.decodeOptionalObjectInput(
        map['membershipPrivacy'],
        ProjectAuthPoliciesMembershipPrivacy.fromMap,
      ),
      mfaFactors: pulumi.decodeOptionalObjectInput(
        map['mfaFactors'],
        ProjectAuthPoliciesMfaFactors.fromMap,
      ),
      passkeyRpId: pulumi.decodeOptionalInput(
        map['passkeyRpId'],
        pulumi.decodeString,
      ),
      passwordDictionary: pulumi.decodeOptionalInput(
        map['passwordDictionary'],
        pulumi.decodeBool,
      ),
      passwordHistory: pulumi.decodeOptionalInput(
        map['passwordHistory'],
        pulumi.decodeInt,
      ),
      passwordPersonalData: pulumi.decodeOptionalInput(
        map['passwordPersonalData'],
        pulumi.decodeBool,
      ),
      passwordPwned: pulumi.decodeOptionalObjectInput(
        map['passwordPwned'],
        ProjectAuthPoliciesPasswordPwned.fromMap,
      ),
      passwordRotation: pulumi.decodeOptionalObjectInput(
        map['passwordRotation'],
        ProjectAuthPoliciesPasswordRotation.fromMap,
      ),
      passwordStrength: pulumi.decodeOptionalObjectInput(
        map['passwordStrength'],
        ProjectAuthPoliciesPasswordStrength.fromMap,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      sessionAlert: pulumi.decodeOptionalInput(
        map['sessionAlert'],
        pulumi.decodeBool,
      ),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeInt,
      ),
      sessionInvalidation: pulumi.decodeOptionalInput(
        map['sessionInvalidation'],
        pulumi.decodeBool,
      ),
      sessionLimit: pulumi.decodeOptionalInput(
        map['sessionLimit'],
        pulumi.decodeInt,
      ),
      userLimit: pulumi.decodeOptionalInput(map['userLimit'], pulumi.decodeInt),
    );
  }
}
