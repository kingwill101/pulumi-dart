// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DirectoryConfigServiceAccountCredentials({
  /// User name of the account. This account must have the following privileges: create computer objects, join computers to the domain, and change/reset the password on descendant computer objects for the organizational units specified.
  required final pulumi.Input<String> accountName,

  /// Password for the account.
  required final pulumi.Input<String> accountPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'accountPassword': accountPassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      accountPassword: pulumi.decodeInput(
        map['accountPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
