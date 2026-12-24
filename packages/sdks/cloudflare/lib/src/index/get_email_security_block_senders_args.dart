// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_email_security_block_senders_get_email_security_block_senders_args_doc}
/// Arguments for getEmailSecurityBlockSenders.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_security_block_senders_get_email_security_block_senders_args_doc}
class const GetEmailSecurityBlockSendersArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? direction,
  final pulumi.Input<bool?>? expired,
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<String?>? order,
  final pulumi.Input<String?>? pattern,
  final pulumi.Input<String?>? patternType,
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'direction': ?direction,
      'expired': ?expired,
      'maxItems': ?maxItems,
      'order': ?order,
      'pattern': ?pattern,
      'patternType': ?patternType,
      'search': ?search,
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
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      patternType: pulumi.decodeOptionalInput(
        map['patternType'],
        pulumi.decodeString,
      ),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
