// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listStorageAccountSAS.
class const ListStorageAccountSASResult({
  /// List SAS credentials of storage account.
  final String? accountSasToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountSasToken': ?accountSasToken};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountSasToken: pulumi.decodeOptional(
        map['accountSasToken'],
        pulumi.decodeString,
      ),
    );
  }
}
