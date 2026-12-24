// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queue_settings.dart';

/// {@template pulumi_index_queue_queue_args_doc}
/// The set of arguments for Queue.
/// {@endtemplate}
/// {@macro pulumi_index_queue_queue_args_doc}
class const QueueArgs({
  /// A Resource identifier.
  required final pulumi.Input<String> accountId,

  /// Available values: "eu", "us", "fedramp".
  final pulumi.Input<String?>? jurisdiction,
  required final pulumi.Input<String> queueName,

  /// Optional delivery and message retention settings for the new queue.
  final pulumi.Input<QueueSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'jurisdiction': ?jurisdiction,
      'queueName': queueName,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        QueueSettings.fromMap,
      ),
    );
  }
}
