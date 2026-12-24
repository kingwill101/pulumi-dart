// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_email_security_block_sender_email_security_block_sender_args_doc}
/// The set of arguments for EmailSecurityBlockSender.
/// {@endtemplate}
/// {@macro pulumi_index_email_security_block_sender_email_security_block_sender_args_doc}
class const EmailSecurityBlockSenderArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? comments,

  /// Timestamp at which the pattern expires. After this time, Email Security ignores the pattern. The value must lie in the future. Send `null` to clear the expiration.
  final pulumi.Input<String?>? expiresAt,

  /// Whether `pattern` is a regular expression instead of a literal value.
  required final pulumi.Input<bool> isRegex,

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
      'accountId': accountId,
      'comments': ?comments,
      'expiresAt': ?expiresAt,
      'isRegex': isRegex,
      'pattern': pattern,
      'patternType': patternType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      comments: pulumi.decodeOptionalInput(
        map['comments'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
      isRegex: pulumi.decodeInput(map['isRegex'], pulumi.decodeBool),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
      patternType: pulumi.decodeInput(map['patternType'], pulumi.decodeString),
    );
  }
}
