// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_email_security_allow_policies_get_email_security_allow_policies_args_doc}
/// Arguments for getEmailSecurityAllowPolicies.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_security_allow_policies_get_email_security_allow_policies_args_doc}
class const GetEmailSecurityAllowPoliciesArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? direction,
  final pulumi.Input<bool?>? expired,
  final pulumi.Input<bool?>? isAcceptableSender,
  final pulumi.Input<bool?>? isExemptRecipient,
  final pulumi.Input<bool?>? isTrustedSender,
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<String?>? order,
  final pulumi.Input<String?>? pattern,
  final pulumi.Input<String?>? patternType,
  final pulumi.Input<String?>? search,
  final pulumi.Input<bool?>? verifySender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'direction': ?direction,
      'expired': ?expired,
      'isAcceptableSender': ?isAcceptableSender,
      'isExemptRecipient': ?isExemptRecipient,
      'isTrustedSender': ?isTrustedSender,
      'maxItems': ?maxItems,
      'order': ?order,
      'pattern': ?pattern,
      'patternType': ?patternType,
      'search': ?search,
      'verifySender': ?verifySender,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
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
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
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
