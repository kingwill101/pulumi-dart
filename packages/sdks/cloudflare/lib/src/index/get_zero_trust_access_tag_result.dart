// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustAccessTag.
class const GetZeroTrustAccessTagResult({
  /// Identifier.
  final String? accountId,

  /// The name of the tag
  final String? id,

  /// The name of the tag
  final String? name,

  /// The name of the tag
  final String? tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'name': ?name,
      'tagName': ?tagName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tagName: pulumi.decodeOptional(map['tagName'], pulumi.decodeString),
    );
  }
}
