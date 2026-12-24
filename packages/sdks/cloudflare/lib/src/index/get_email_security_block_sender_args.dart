// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_block_sender_filter.dart';

/// {@template pulumi_index_get_email_security_block_sender_get_email_security_block_sender_args_doc}
/// Arguments for getEmailSecurityBlockSender.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_security_block_sender_get_email_security_block_sender_args_doc}
class const GetEmailSecurityBlockSenderArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetEmailSecurityBlockSenderFilter?>? filter,
  final pulumi.Input<String?>? patternId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetEmailSecurityBlockSenderFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'patternId': ?patternId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetEmailSecurityBlockSenderFilter.fromMap,
      ),
      patternId: pulumi.decodeOptionalInput(
        map['patternId'],
        pulumi.decodeString,
      ),
    );
  }
}
