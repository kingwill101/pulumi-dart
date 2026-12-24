// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_allow_policies_result.dart';

/// Result data returned by getEmailSecurityAllowPolicies.
class const GetEmailSecurityAllowPoliciesInvokeResult({
  final String? accountId,
  final String? direction,
  final bool? expired,
  final bool? isAcceptableSender,
  final bool? isExemptRecipient,
  final bool? isTrustedSender,
  final int? maxItems,
  final String? order,
  final String? pattern,
  final String? patternType,
  final List<GetEmailSecurityAllowPoliciesResult>? results,
  final String? search,
  final bool? verifySender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'expired': ?expired,
      'isAcceptableSender': ?isAcceptableSender,
      'isExemptRecipient': ?isExemptRecipient,
      'isTrustedSender': ?isTrustedSender,
      'maxItems': ?maxItems,
      'order': ?order,
      'pattern': ?pattern,
      'patternType': ?patternType,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEmailSecurityAllowPoliciesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
      'verifySender': ?verifySender,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      expired: pulumi.decodeOptional(map['expired'], pulumi.decodeBool),
      isAcceptableSender: pulumi.decodeOptional(
        map['isAcceptableSender'],
        pulumi.decodeBool,
      ),
      isExemptRecipient: pulumi.decodeOptional(
        map['isExemptRecipient'],
        pulumi.decodeBool,
      ),
      isTrustedSender: pulumi.decodeOptional(
        map['isTrustedSender'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      pattern: pulumi.decodeOptional(map['pattern'], pulumi.decodeString),
      patternType: pulumi.decodeOptional(
        map['patternType'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEmailSecurityAllowPoliciesResult.fromMap,
        ),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
      verifySender: pulumi.decodeOptional(
        map['verifySender'],
        pulumi.decodeBool,
      ),
    );
  }
}
