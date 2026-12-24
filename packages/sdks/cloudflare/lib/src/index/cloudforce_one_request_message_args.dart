// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_cloudforce_one_request_message_cloudforce_one_request_message_args_doc}
/// The set of arguments for CloudforceOneRequestMessage.
/// {@endtemplate}
/// {@macro pulumi_index_cloudforce_one_request_message_cloudforce_one_request_message_args_doc}
class const CloudforceOneRequestMessageArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Content of message.
  final pulumi.Input<String?>? content,

  /// UUID.
  required final pulumi.Input<String> requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'content': ?content,
      'requestId': requestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      requestId: pulumi.decodeInput(map['requestId'], pulumi.decodeString),
    );
  }
}
