import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_auth_methods_project_auth_methods_args_doc}
/// The set of arguments for ProjectAuthMethods.
/// {@endtemplate}
/// {@macro pulumi_index_project_auth_methods_project_auth_methods_args_doc}
class const ProjectAuthMethodsArgs({
  /// Whether users can create anonymous sessions. Defaults to `true`.
  final pulumi.Input<bool?>? anonymous,

  /// Whether users can sign in with a one-time code sent to their email address. Defaults to `true`.
  final pulumi.Input<bool?>? emailOtp,

  /// Whether users can sign up and sign in with an email address and password. Defaults to `true`.
  final pulumi.Input<bool?>? emailPassword,

  /// Whether users can join the project by accepting a team invitation. Defaults to `true`.
  final pulumi.Input<bool?>? invites,

  /// Whether users can create JWTs for their session. Defaults to `true`.
  final pulumi.Input<bool?>? jwt,

  /// Whether users can sign in with a magic URL sent to their email address. Defaults to `true`.
  final pulumi.Input<bool?>? magicUrl,

  /// Whether users can sign in with a one-time code sent to their phone number by SMS. Defaults to `true`.
  final pulumi.Input<bool?>? phone,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anonymous': ?anonymous,
      'emailOtp': ?emailOtp,
      'emailPassword': ?emailPassword,
      'invites': ?invites,
      'jwt': ?jwt,
      'magicUrl': ?magicUrl,
      'phone': ?phone,
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anonymous: pulumi.decodeOptionalInput(
        map['anonymous'],
        pulumi.decodeBool,
      ),
      emailOtp: pulumi.decodeOptionalInput(map['emailOtp'], pulumi.decodeBool),
      emailPassword: pulumi.decodeOptionalInput(
        map['emailPassword'],
        pulumi.decodeBool,
      ),
      invites: pulumi.decodeOptionalInput(map['invites'], pulumi.decodeBool),
      jwt: pulumi.decodeOptionalInput(map['jwt'], pulumi.decodeBool),
      magicUrl: pulumi.decodeOptionalInput(map['magicUrl'], pulumi.decodeBool),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeBool),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
