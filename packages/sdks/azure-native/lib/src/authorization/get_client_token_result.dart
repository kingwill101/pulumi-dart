// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClientToken.
class const GetClientTokenResult({
  /// OAuth token for Azure Management API and SDK authentication.
  final String? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'token': ?token};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      token: pulumi.decodeOptional(map['token'], pulumi.decodeString),
    );
  }
}
