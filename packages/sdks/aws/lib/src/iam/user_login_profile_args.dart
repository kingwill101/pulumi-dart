// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_user_login_profile_user_login_profile_args_doc}
/// The set of arguments for UserLoginProfile.
/// {@endtemplate}
/// {@macro pulumi_iam_user_login_profile_user_login_profile_args_doc}
class const UserLoginProfileArgs({
  /// The length of the generated password on resource creation. Only applies on resource creation. Drift detection is not possible with this argument. Default value is `20`.
  final pulumi.Input<int?>? passwordLength,

  /// Whether the user should be forced to reset the generated password on resource creation. Only applies on resource creation.
  final pulumi.Input<bool?>? passwordResetRequired,

  /// Either a base-64 encoded PGP public key, or a keybase username in the form `keybase:username`. Only applies on resource creation. Drift detection is not possible with this argument.
  final pulumi.Input<String?>? pgpKey,

  /// The IAM user's name.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordLength': ?passwordLength,
      'passwordResetRequired': ?passwordResetRequired,
      'pgpKey': ?pgpKey,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordLength: pulumi.decodeOptionalInput(
        map['passwordLength'],
        pulumi.decodeInt,
      ),
      passwordResetRequired: pulumi.decodeOptionalInput(
        map['passwordResetRequired'],
        pulumi.decodeBool,
      ),
      pgpKey: pulumi.decodeOptionalInput(map['pgpKey'], pulumi.decodeString),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
