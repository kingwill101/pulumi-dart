// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listIntegrationRuntimeAuthKeys.
class const ListIntegrationRuntimeAuthKeysResult({
  /// The primary integration runtime authentication key.
  final String? authKey1,

  /// The secondary integration runtime authentication key.
  final String? authKey2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'authKey1': ?authKey1, 'authKey2': ?authKey2};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authKey1: pulumi.decodeOptional(map['authKey1'], pulumi.decodeString),
      authKey2: pulumi.decodeOptional(map['authKey2'], pulumi.decodeString),
    );
  }
}
