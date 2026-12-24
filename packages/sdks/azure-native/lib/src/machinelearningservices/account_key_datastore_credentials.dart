// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_key_datastore_secrets.dart';

/// Account key datastore credentials configuration.
class const AccountKeyDatastoreCredentials({
  /// Enum to determine the datastore credentials type.
  /// Expected value is 'AccountKey'.
  required final pulumi.Input<String> credentialsType,

  /// [Required] Storage account secrets.
  required final pulumi.Input<AccountKeyDatastoreSecrets> secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialsType': credentialsType,
      'secrets':
          pulumi.Input.mapInputValue<
            AccountKeyDatastoreSecrets,
            Map<String, dynamic>
          >(secrets, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsType: pulumi.decodeInput(
        map['credentialsType'],
        pulumi.decodeString,
      ),
      secrets: pulumi.decodeObjectInput(
        map['secrets'],
        AccountKeyDatastoreSecrets.fromMap,
      ),
    );
  }
}
