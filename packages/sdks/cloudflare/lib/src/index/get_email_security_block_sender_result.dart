// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_block_sender_filter.dart';

/// Result data returned by getEmailSecurityBlockSender.
class const GetEmailSecurityBlockSenderResult({
  final String? accountId,
  final String? comments,
  final String? createdAt,
  final String? expiresAt,
  final GetEmailSecurityBlockSenderFilter? filter,
  final String? id,
  final bool? isRegex,
  final String? lastModified,
  final String? modifiedAt,
  final String? pattern,
  final String? patternId,
  final String? patternType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comments': ?comments,
      'createdAt': ?createdAt,
      'expiresAt': ?expiresAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'isRegex': ?isRegex,
      'lastModified': ?lastModified,
      'modifiedAt': ?modifiedAt,
      'pattern': ?pattern,
      'patternId': ?patternId,
      'patternType': ?patternType,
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
        GetEmailSecurityBlockSenderFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isRegex: pulumi.decodeOptional(map['isRegex'], pulumi.decodeBool),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      pattern: pulumi.decodeOptional(map['pattern'], pulumi.decodeString),
      patternId: pulumi.decodeOptional(map['patternId'], pulumi.decodeString),
      patternType: pulumi.decodeOptional(
        map['patternType'],
        pulumi.decodeString,
      ),
    );
  }
}
