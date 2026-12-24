// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFlagshipApp.
class const GetFlagshipAppResult({
  /// Cloudflare account ID that owns the Flagship app.
  final String? accountId,

  /// Flagship app ID returned when the app was created.
  final String? appId,
  final String? createdAt,

  /// Flagship app ID returned when the app was created.
  final String? id,
  final String? name,
  final String? updatedAt,

  /// Email of the actor who last modified the app, or `edge-gateway` for gateway-authenticated changes.
  final String? updatedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appId': ?appId,
      'createdAt': ?createdAt,
      'id': ?id,
      'name': ?name,
      'updatedAt': ?updatedAt,
      'updatedBy': ?updatedBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      updatedBy: pulumi.decodeOptional(map['updatedBy'], pulumi.decodeString),
    );
  }
}
