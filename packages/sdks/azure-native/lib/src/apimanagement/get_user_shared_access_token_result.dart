// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUserSharedAccessToken.
class const GetUserSharedAccessTokenResult({
  /// Shared Access Authorization token for the User.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
