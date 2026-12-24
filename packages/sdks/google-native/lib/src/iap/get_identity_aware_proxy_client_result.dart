// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIdentityAwareProxyClient.
class const GetIdentityAwareProxyClientResult({
  /// Human-friendly name given to the OAuth client.
  final String? displayName,

  /// Unique identifier of the OAuth client.
  final String? name,

  /// Client secret of the OAuth client.
  final String? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'name': ?name,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeString),
    );
  }
}
