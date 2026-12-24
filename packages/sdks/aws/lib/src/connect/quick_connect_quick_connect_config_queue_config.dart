// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QuickConnectQuickConnectConfigQueueConfig({
  /// Specifies the identifier of the contact flow.
  required final pulumi.Input<String> contactFlowId,

  /// Specifies the identifier for the queue.
  required final pulumi.Input<String> queueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactFlowId': contactFlowId,
      'queueId': queueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactFlowId: pulumi.decodeInput(
        map['contactFlowId'],
        pulumi.decodeString,
      ),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
    );
  }
}
