// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustAccessCustomPage.
class const GetZeroTrustAccessCustomPageResult({
  /// Identifier.
  final String? accountId,

  /// Contract version of the page's Liquid template. Present (&gt;= 1) marks a sanitized template; absent or 0 marks a legacy page served verbatim.
  final int? contractVersion,

  /// Custom page HTML.
  final String? customHtml,

  /// UUID.
  final String? customPageId,

  /// UUID.
  final String? id,

  /// Custom page name.
  final String? name,

  /// Custom page type.
  /// Available values: "identityDenied", "forbidden", "login", "interstitial".
  final String? type,

  /// UUID.
  final String? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'contractVersion': ?contractVersion,
      'customHtml': ?customHtml,
      'customPageId': ?customPageId,
      'id': ?id,
      'name': ?name,
      'type': ?type,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      contractVersion: pulumi.decodeOptional(
        map['contractVersion'],
        pulumi.decodeInt,
      ),
      customHtml: pulumi.decodeOptional(map['customHtml'], pulumi.decodeString),
      customPageId: pulumi.decodeOptional(
        map['customPageId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
    );
  }
}
