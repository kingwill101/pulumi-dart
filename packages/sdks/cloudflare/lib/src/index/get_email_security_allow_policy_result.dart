// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_allow_policy_filter.dart';

/// Result data returned by getEmailSecurityAllowPolicy.
class const GetEmailSecurityAllowPolicyResult({
  final String? accountId,
  final String? comments,
  final String? createdAt,
  final String? expiresAt,
  final GetEmailSecurityAllowPolicyFilter? filter,
  final String? id,
  final bool? isAcceptableSender,
  final bool? isExemptRecipient,
  final bool? isRecipient,
  final bool? isRegex,
  final bool? isSender,
  final bool? isSpoof,
  final bool? isTrustedSender,
  final String? lastModified,
  final String? modifiedAt,
  final String? pattern,
  final String? patternType,
  final String? policyId,
  final bool? verifySender,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comments': ?comments,
      'createdAt': ?createdAt,
      'expiresAt': ?expiresAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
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
      'policyId': ?policyId,
      'verifySender': ?verifySender,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      comments: pulumi.decodeOptional(map['comments'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      expiresAt: pulumi.decodeOptional(map['expiresAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetEmailSecurityAllowPolicyFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isAcceptableSender: pulumi.decodeOptional(
        map['isAcceptableSender'],
        pulumi.decodeBool,
      ),
      isExemptRecipient: pulumi.decodeOptional(
        map['isExemptRecipient'],
        pulumi.decodeBool,
      ),
      isRecipient: pulumi.decodeOptional(map['isRecipient'], pulumi.decodeBool),
      isRegex: pulumi.decodeOptional(map['isRegex'], pulumi.decodeBool),
      isSender: pulumi.decodeOptional(map['isSender'], pulumi.decodeBool),
      isSpoof: pulumi.decodeOptional(map['isSpoof'], pulumi.decodeBool),
      isTrustedSender: pulumi.decodeOptional(
        map['isTrustedSender'],
        pulumi.decodeBool,
      ),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      pattern: pulumi.decodeOptional(map['pattern'], pulumi.decodeString),
      patternType: pulumi.decodeOptional(
        map['patternType'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      verifySender: pulumi.decodeOptional(
        map['verifySender'],
        pulumi.decodeBool,
      ),
    );
  }
}
