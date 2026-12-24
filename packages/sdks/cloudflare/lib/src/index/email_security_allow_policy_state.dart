// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EmailSecurityAllowPolicy resources.
class const EmailSecurityAllowPolicyState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? comments,
  final pulumi.Input<String?>? createdAt,

  /// Timestamp at which the policy expires. After this time, Email Security ignores the policy. The value must lie in the future. Send `null` to clear the expiration.
  final pulumi.Input<String?>? expiresAt,

  /// Exempts messages from this sender from Spam, Spoof and Bulk dispositions only; Malicious and Suspicious dispositions still apply.
  final pulumi.Input<bool?>? isAcceptableSender,

  /// Bypasses all detections for messages to this recipient.
  final pulumi.Input<bool?>? isExemptRecipient,

  /// Deprecated as of July 1, 2025. Use `isExemptRecipient` instead. End of life: July 1, 2026.
  final pulumi.Input<bool?>? isRecipient,
  final pulumi.Input<bool?>? isRegex,

  /// Deprecated as of July 1, 2025. Use `isTrustedSender` instead. End of life: July 1, 2026.
  final pulumi.Input<bool?>? isSender,

  /// Deprecated as of July 1, 2025. Use `isAcceptableSender` instead. End of life: July 1, 2026.
  final pulumi.Input<bool?>? isSpoof,

  /// Bypasses all detections and link following for messages from this sender.
  final pulumi.Input<bool?>? isTrustedSender,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  final pulumi.Input<String?>? lastModified,
  final pulumi.Input<String?>? modifiedAt,

  /// The pattern value to match. The format depends on `patternType`: a valid email address for EMAIL (e.g. `user@example.com`), a valid domain name for DOMAIN (e.g. `example.com`), or a plain IPv4 or IPv6 address or CIDR block for IP (e.g. `1.2.3.4`, `1.2.3.0/24`, `2606:4700:4700::1111`, or `2606:4700:4700::/48`); the API rejects private or unique-local, loopback, link-local, unspecified, and IPv4 broadcast addresses, including their IPv4-mapped IPv6 equivalents. The API also rejects a pattern that equals a domain onboarded to the account, ignoring case.
  final pulumi.Input<String?>? pattern,

  /// Type of pattern matching.
  /// - EMAIL: matches a full email address (e.g. `user@example.com`)
  /// - DOMAIN: matches a domain name (e.g. `example.com`)
  /// - IP: matches a plain IPv4 or IPv6 address (e.g. `1.2.3.4` or `2606:4700:4700::1111`) or CIDR block (e.g. `1.2.3.0/24` or `2606:4700:4700::/48`). The API rejects private or unique-local, loopback, link-local, unspecified, and IPv4 broadcast addresses, including their IPv4-mapped IPv6 equivalents.
  /// - UNKNOWN: deprecated; you cannot use this when creating or updating policies, but it may appear on existing entries.
  /// Available values: "EMAIL", "DOMAIN", "IP", "UNKNOWN".
  final pulumi.Input<String?>? patternType,

  /// Enforce DMARC, SPF or DKIM authentication. When on, Email Security only honors policies that pass authentication.
  final pulumi.Input<bool?>? verifySender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comments': ?comments,
      'createdAt': ?createdAt,
      'expiresAt': ?expiresAt,
      'isAcceptableSender': ?isAcceptableSender,
      'isExemptRecipient': ?isExemptRecipient,
      'isRecipient': ?isRecipient,
      'isRegex': ?isRegex,
      'isSender': ?isSender,
      'isSpoof': ?isSpoof,
      'isTrustedSender': ?isTrustedSender,
      'lastModified': ?lastModified,
      'modifiedAt': ?modifiedAt,
      'pattern': ?pattern,
      'patternType': ?patternType,
      'verifySender': ?verifySender,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      comments: pulumi.decodeOptionalInput(
        map['comments'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
      isAcceptableSender: pulumi.decodeOptionalInput(
        map['isAcceptableSender'],
        pulumi.decodeBool,
      ),
      isExemptRecipient: pulumi.decodeOptionalInput(
        map['isExemptRecipient'],
        pulumi.decodeBool,
      ),
      isRecipient: pulumi.decodeOptionalInput(
        map['isRecipient'],
        pulumi.decodeBool,
      ),
      isRegex: pulumi.decodeOptionalInput(map['isRegex'], pulumi.decodeBool),
      isSender: pulumi.decodeOptionalInput(map['isSender'], pulumi.decodeBool),
      isSpoof: pulumi.decodeOptionalInput(map['isSpoof'], pulumi.decodeBool),
      isTrustedSender: pulumi.decodeOptionalInput(
        map['isTrustedSender'],
        pulumi.decodeBool,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      patternType: pulumi.decodeOptionalInput(
        map['patternType'],
        pulumi.decodeString,
      ),
      verifySender: pulumi.decodeOptionalInput(
        map['verifySender'],
        pulumi.decodeBool,
      ),
    );
  }
}
