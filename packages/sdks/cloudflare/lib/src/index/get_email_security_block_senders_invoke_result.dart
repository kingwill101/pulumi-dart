// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_block_senders_result.dart';

/// Result data returned by getEmailSecurityBlockSenders.
class const GetEmailSecurityBlockSendersInvokeResult({
  final String? accountId,
  final String? direction,
  final bool? expired,
  final int? maxItems,
  final String? order,
  final String? pattern,
  final String? patternType,
  final List<GetEmailSecurityBlockSendersResult>? results,
  final String? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'expired': ?expired,
      'maxItems': ?maxItems,
      'order': ?order,
      'pattern': ?pattern,
      'patternType': ?patternType,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEmailSecurityBlockSendersResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      expired: pulumi.decodeOptional(map['expired'], pulumi.decodeBool),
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
          GetEmailSecurityBlockSendersResult.fromMap,
        ),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
    );
  }
}
