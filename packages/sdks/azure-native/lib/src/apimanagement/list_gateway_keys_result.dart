// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listGatewayKeys.
class const ListGatewayKeysResult({
  /// Primary gateway key.
  final String? primary,

  /// Secondary gateway key.
  final String? secondary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'primary': ?primary, 'secondary': ?secondary};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primary: pulumi.decodeOptional(map['primary'], pulumi.decodeString),
      secondary: pulumi.decodeOptional(map['secondary'], pulumi.decodeString),
    );
  }
}
