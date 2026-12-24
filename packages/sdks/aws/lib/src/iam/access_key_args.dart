// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_access_key_access_key_args_doc}
/// The set of arguments for AccessKey.
/// {@endtemplate}
/// {@macro pulumi_iam_access_key_access_key_args_doc}
class const AccessKeyArgs({
  /// Either a base-64 encoded PGP public key, or a keybase username in the form `keybase:some_person_that_exists`, for use in the `encryptedSecret` output attribute. If providing a base-64 encoded PGP public key, make sure to provide the "raw" version and not the "armored" one (e.g. avoid passing the `-a` option to `gpg --export`).
  final pulumi.Input<String?>? pgpKey,

  /// Access key status to apply. Defaults to `Active`. Valid values are `Active` and `Inactive`.
  final pulumi.Input<String?>? status,

  /// IAM user to associate with this access key.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pgpKey': ?pgpKey,
      'status': ?status,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pgpKey: pulumi.decodeOptionalInput(map['pgpKey'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
