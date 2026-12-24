// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_serviceaccount_get_account_key_get_account_key_args_doc}
/// Arguments for getAccountKey.
/// {@endtemplate}
/// {@macro pulumi_serviceaccount_get_account_key_get_account_key_args_doc}
class const GetAccountKeyArgs({
  /// The name of the service account key. This must have format
  /// `projects/{PROJECT_ID}/serviceAccounts/{ACCOUNT}/keys/{KEYID}`, where `{ACCOUNT}`
  /// is the email address or unique id of the service account.
  required final pulumi.Input<String> name,

  /// The output format of the public key requested. TYPE_X509_PEM_FILE is the default output format.
  final pulumi.Input<String?>? publicKeyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'publicKeyType': ?publicKeyType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicKeyType: pulumi.decodeOptionalInput(
        map['publicKeyType'],
        pulumi.decodeString,
      ),
    );
  }
}
