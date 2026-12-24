// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_stream_webhook_stream_webhook_args_doc}
/// The set of arguments for StreamWebhook.
/// {@endtemplate}
/// {@macro pulumi_index_stream_webhook_stream_webhook_args_doc}
class const StreamWebhookArgs({
  /// The account identifier tag.
  required final pulumi.Input<String> accountId,

  /// The URL where webhooks will be sent.
  final pulumi.Input<String?>? notificationUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'notificationUrl': ?notificationUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      notificationUrl: pulumi.decodeOptionalInput(
        map['notificationUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
