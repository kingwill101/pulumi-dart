// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobJobStorageAccount({
  /// The account key for the Azure storage account.
  final pulumi.Input<String?>? accountKey,

  /// The name of the Azure storage account.
  required final pulumi.Input<String> accountName,

  /// The authentication mode of the storage account. Possible values are `ConnectionString` and `Msi`. Defaults to `ConnectionString`.
  final pulumi.Input<String?>? authenticationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'accountName': accountName,
      'authenticationMode': ?authenticationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
