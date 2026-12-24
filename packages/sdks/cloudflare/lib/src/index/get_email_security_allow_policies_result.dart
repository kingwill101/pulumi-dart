// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSecurityAllowPoliciesResult({
  required final pulumi.Input<String> comments,
  required final pulumi.Input<String> createdAt,

  /// Timestamp at which the policy expires. After this time, Email Security ignores the policy. The value must lie in the future. Send `null` to clear the expiration.
  required final pulumi.Input<String> expiresAt,

  /// Allow policy identifier.
  required final pulumi.Input<String> id,

  /// Exempts messages from this sender from Spam, Spoof and Bulk dispositions only; Malicious and Suspicious dispositions still apply.
  required final pulumi.Input<bool> isAcceptableSender,

  /// Bypasses all detections for messages to this recipient.
  required final pulumi.Input<bool> isExemptRecipient,

  /// Deprecated as of July 1, 2025. Use `isExemptRecipient` instead. End of life: July 1, 2026.
  required final pulumi.Input<bool> isRecipient,
  required final pulumi.Input<bool> isRegex,

  /// Deprecated as of July 1, 2025. Use `isTrustedSender` instead. End of life: July 1, 2026.
  required final pulumi.Input<bool> isSender,

  /// Deprecated as of July 1, 2025. Use `isAcceptableSender` instead. End of life: July 1, 2026.
  required final pulumi.Input<bool> isSpoof,

  /// Bypasses all detections and link following for messages from this sender.
  required final pulumi.Input<bool> isTrustedSender,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  required final pulumi.Input<String> lastModified,
  required final pulumi.Input<String> modifiedAt,

  /// The pattern value to match. The format depends on `patternType`: a valid email address for EMAIL (e.g. `user@example.com`), a valid domain name for DOMAIN (e.g. `example.com`), or a plain IPv4 or IPv6 address or CIDR block for IP (e.g. `1.2.3.4`, `1.2.3.0/24`, `2606:4700:4700::1111`, or `2606:4700:4700::/48`); the API rejects private or unique-local, loopback, link-local, unspecified, and IPv4 broadcast addresses, including their IPv4-mapped IPv6 equivalents. The API also rejects a pattern that equals a domain onboarded to the account, ignoring case.
  required final pulumi.Input<String> pattern,

  /// Type of pattern matching.
  /// - EMAIL: matches a full email address (e.g. `user@example.com`)
  /// - DOMAIN: matches a domain name (e.g. `example.com`)
  /// - IP: matches a plain IPv4 or IPv6 address (e.g. `1.2.3.4` or `2606:4700:4700::1111`) or CIDR block (e.g. `1.2.3.0/24` or `2606:4700:4700::/48`). The API rejects private or unique-local, loopback, link-local, unspecified, and IPv4 broadcast addresses, including their IPv4-mapped IPv6 equivalents.
  /// - UNKNOWN: deprecated; you cannot use this when creating or updating policies, but it may appear on existing entries.
  /// Available values: "EMAIL", "DOMAIN", "IP", "UNKNOWN".
  required final pulumi.Input<String> patternType,

  /// Enforce DMARC, SPF or DKIM authentication. When on, Email Security only honors policies that pass authentication.
  required final pulumi.Input<bool> verifySender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comments': comments,
      'createdAt': createdAt,
      'expiresAt': expiresAt,
      'id': id,
      'isAcceptableSender': isAcceptableSender,
      'isExemptRecipient': isExemptRecipient,
      'isRecipient': isRecipient,
      'isRegex': isRegex,
      'isSender': isSender,
      'isSpoof': isSpoof,
      'isTrustedSender': isTrustedSender,
      'lastModified': lastModified,
      'modifiedAt': modifiedAt,
      'pattern': pattern,
      'patternType': patternType,
      'verifySender': verifySender,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comments: pulumi.decodeInput(map['comments'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isAcceptableSender: pulumi.decodeInput(
        map['isAcceptableSender'],
        pulumi.decodeBool,
      ),
      isExemptRecipient: pulumi.decodeInput(
        map['isExemptRecipient'],
        pulumi.decodeBool,
      ),
      isRecipient: pulumi.decodeInput(map['isRecipient'], pulumi.decodeBool),
      isRegex: pulumi.decodeInput(map['isRegex'], pulumi.decodeBool),
      isSender: pulumi.decodeInput(map['isSender'], pulumi.decodeBool),
      isSpoof: pulumi.decodeInput(map['isSpoof'], pulumi.decodeBool),
      isTrustedSender: pulumi.decodeInput(
        map['isTrustedSender'],
        pulumi.decodeBool,
      ),
      lastModified: pulumi.decodeInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
      patternType: pulumi.decodeInput(map['patternType'], pulumi.decodeString),
      verifySender: pulumi.decodeInput(map['verifySender'], pulumi.decodeBool),
    );
  }
}
