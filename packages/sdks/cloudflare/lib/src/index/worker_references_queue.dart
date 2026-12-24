// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerReferencesQueue({
  /// ID of the queue consumer configuration.
  final pulumi.Input<String?>? queueConsumerId,

  /// ID of the queue.
  final pulumi.Input<String?>? queueId,

  /// Name of the queue.
  final pulumi.Input<String?>? queueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queueConsumerId': ?queueConsumerId,
      'queueId': ?queueId,
      'queueName': ?queueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queueConsumerId: pulumi.decodeOptionalInput(
        map['queueConsumerId'],
        pulumi.decodeString,
      ),
      queueId: pulumi.decodeOptionalInput(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeOptionalInput(
        map['queueName'],
        pulumi.decodeString,
      ),
    );
  }
}
