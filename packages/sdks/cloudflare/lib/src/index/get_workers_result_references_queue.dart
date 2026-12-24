// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersResultReferencesQueue({
  /// ID of the queue consumer configuration.
  required final pulumi.Input<String> queueConsumerId,

  /// ID of the queue.
  required final pulumi.Input<String> queueId,

  /// Name of the queue.
  required final pulumi.Input<String> queueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queueConsumerId': queueConsumerId,
      'queueId': queueId,
      'queueName': queueName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queueConsumerId: pulumi.decodeInput(
        map['queueConsumerId'],
        pulumi.decodeString,
      ),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
    );
  }
}
