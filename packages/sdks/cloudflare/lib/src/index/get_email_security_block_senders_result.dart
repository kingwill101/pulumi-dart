// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSecurityBlockSendersResult({
  required final pulumi.Input<String> comments,
  required final pulumi.Input<String> createdAt,

  /// Timestamp at which the pattern expires. After this time, Email Security ignores the pattern. The value must lie in the future. Send `null` to clear the expiration.
  required final pulumi.Input<String> expiresAt,

  /// Blocked sender pattern identifier.
  required final pulumi.Input<String> id,

  /// Whether `pattern` is a regular expression instead of a literal value.
  required final pulumi.Input<bool> isRegex,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  required final pulumi.Input<String> lastModified,
  required final pulumi.Input<String> modifiedAt,

  /// The pattern value to match. The format depends on `patternType`: a valid email address for EMAIL (e.g. `user@example.com`), a valid domain name for DOMAIN (e.g. `example.com`), or a plain IPv4 or IPv6 address or CIDR block for IP (e.g. `1.2.3.4`, `1.2.3.0/24`, `2606:4700:4700::1111`, or `2606:4700:4700::/48`); the API rejects private or unique-local, loopback, link-local, unspecified, and IPv4 broadcast addresses, including their IPv4-mapped IPv6 equivalents.
  required final pulumi.Input<String> pattern,

  /// Type of pattern matching.
  /// - EMAIL: matches a full email address (e.g. `user@example.com`)
  /// - DOMAIN: matches a domain name (e.g. `example.com`)
  /// - IP: matches a plain IPv4 or IPv6 address (e.g. `1.2.3.4` or `2606:4700:4700::1111`) or CIDR block (e.g. `1.2.3.0/24` or `2606:4700:4700::/48`). The API rejects private or unique-local, loopback, link-local, unspecified, and IPv4 broadcast addresses, including their IPv4-mapped IPv6 equivalents.
  /// - UNKNOWN: deprecated; you cannot use this when creating or updating policies, but it may appear on existing entries.
  /// Available values: "EMAIL", "DOMAIN", "IP", "UNKNOWN".
  required final pulumi.Input<String> patternType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comments': comments,
      'createdAt': createdAt,
      'expiresAt': expiresAt,
      'id': id,
      'isRegex': isRegex,
      'lastModified': lastModified,
      'modifiedAt': modifiedAt,
      'pattern': pattern,
      'patternType': patternType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comments: pulumi.decodeInput(map['comments'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isRegex: pulumi.decodeInput(map['isRegex'], pulumi.decodeBool),
      lastModified: pulumi.decodeInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
      patternType: pulumi.decodeInput(map['patternType'], pulumi.decodeString),
    );
  }
}
