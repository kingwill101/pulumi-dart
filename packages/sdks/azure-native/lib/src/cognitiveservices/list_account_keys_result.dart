// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listAccountKeys.
class const ListAccountKeysResult({
  /// Gets the value of key 1.
  final String? key1,

  /// Gets the value of key 2.
  final String? key2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key1': ?key1, 'key2': ?key2};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key1: pulumi.decodeOptional(map['key1'], pulumi.decodeString),
      key2: pulumi.decodeOptional(map['key2'], pulumi.decodeString),
    );
  }
}
