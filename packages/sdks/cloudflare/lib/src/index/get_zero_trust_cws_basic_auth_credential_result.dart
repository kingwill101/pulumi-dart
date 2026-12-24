// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_basic_auth_credential_filter.dart';

/// Result data returned by getZeroTrustCwsBasicAuthCredential.
class const GetZeroTrustCwsBasicAuthCredentialResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,
  final String? createdAt,

  /// ID of the credential to retrieve
  final String? credentialId,
  final GetZeroTrustCwsBasicAuthCredentialFilter? filter,

  /// ID of the credential to retrieve
  final String? id,
  final String? updatedAt,

  /// Login presented by the client. Printable ASCII only, excluding space and colon (RFC 7617 forbids a colon in the user-id).
  final String? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'credentialId': ?credentialId,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'updatedAt': ?updatedAt,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      credentialId: pulumi.decodeOptional(
        map['credentialId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustCwsBasicAuthCredentialFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
    );
  }
}
