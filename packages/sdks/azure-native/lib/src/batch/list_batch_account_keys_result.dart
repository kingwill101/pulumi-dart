// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listBatchAccountKeys.
class const ListBatchAccountKeysResult({
  /// The Batch account name.
  final String? accountName,

  /// The primary key associated with the account.
  final String? primary,

  /// The secondary key associated with the account.
  final String? secondary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'primary': ?primary,
      'secondary': ?secondary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      primary: pulumi.decodeOptional(map['primary'], pulumi.decodeString),
      secondary: pulumi.decodeOptional(map['secondary'], pulumi.decodeString),
    );
  }
}
