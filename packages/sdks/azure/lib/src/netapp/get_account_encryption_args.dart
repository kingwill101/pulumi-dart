// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_account_encryption_get_account_encryption_args_doc}
/// Arguments for getAccountEncryption.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_account_encryption_get_account_encryption_args_doc}
class const GetAccountEncryptionArgs({
  /// The ID of the NetApp account where customer managed keys-based encryption is enabled.
  required final pulumi.Input<String> netappAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'netappAccountId': netappAccountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      netappAccountId: pulumi.decodeInput(
        map['netappAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
