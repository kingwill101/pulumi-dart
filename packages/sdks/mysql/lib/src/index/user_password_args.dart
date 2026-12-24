// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_user_password_user_password_args_doc}
/// The set of arguments for UserPassword.
/// {@endtemplate}
/// {@macro pulumi_index_user_password_user_password_args_doc}
class const UserPasswordArgs({
  /// The source host of the user. Defaults to `localhost`.
  final pulumi.Input<String?>? host,

  /// Either a base-64 encoded PGP public key, or a keybase username in the form `keybase:some_person_that_exists`.
  required final pulumi.Input<String> pgpKey,

  /// The IAM user to associate with this access key.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'host': ?host, 'pgpKey': pgpKey, 'user': user};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      pgpKey: pulumi.decodeInput(map['pgpKey'], pulumi.decodeString),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
