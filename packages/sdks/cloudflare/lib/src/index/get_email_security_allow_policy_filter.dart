// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSecurityAllowPolicyFilter({
  /// The sorting direction.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Filter to return only expired policies (`true`) or only policies that still apply (`false`). Omit to return both.
  final pulumi.Input<bool?>? expired,

  /// Filter to show only policies where messages from the sender are exempted from Spam, Spoof, and Bulk dispositions (not Malicious or Suspicious).
  final pulumi.Input<bool?>? isAcceptableSender,

  /// Filter to show only policies where messages to the recipient bypass all detections.
  final pulumi.Input<bool?>? isExemptRecipient,

  /// Filter to show only policies where messages from the sender bypass all detections and link following.
  final pulumi.Input<bool?>? isTrustedSender,

  /// Field to sort by.
  /// Available values: "pattern", "createdAt".
  final pulumi.Input<String?>? order,

  /// Filter by exact pattern value.
  final pulumi.Input<String?>? pattern,

  /// Filter by pattern type.
  /// Available values: "EMAIL", "DOMAIN", "IP", "UNKNOWN".
  final pulumi.Input<String?>? patternType,

  /// Search term for filtering records. Behavior may change.
  final pulumi.Input<String?>? search,

  /// Filter to show only policies that enforce DMARC, SPF, or DKIM authentication.
  final pulumi.Input<bool?>? verifySender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'expired': ?expired,
      'isAcceptableSender': ?isAcceptableSender,
      'isExemptRecipient': ?isExemptRecipient,
      'isTrustedSender': ?isTrustedSender,
      'order': ?order,
      'pattern': ?pattern,
      'patternType': ?patternType,
      'search': ?search,
      'verifySender': ?verifySender,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      expired: pulumi.decodeOptionalInput(map['expired'], pulumi.decodeBool),
      isAcceptableSender: pulumi.decodeOptionalInput(
        map['isAcceptableSender'],
        pulumi.decodeBool,
      ),
      isExemptRecipient: pulumi.decodeOptionalInput(
        map['isExemptRecipient'],
        pulumi.decodeBool,
      ),
      isTrustedSender: pulumi.decodeOptionalInput(
        map['isTrustedSender'],
        pulumi.decodeBool,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      patternType: pulumi.decodeOptionalInput(
        map['patternType'],
        pulumi.decodeString,
      ),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
      verifySender: pulumi.decodeOptionalInput(
        map['verifySender'],
        pulumi.decodeBool,
      ),
    );
  }
}
