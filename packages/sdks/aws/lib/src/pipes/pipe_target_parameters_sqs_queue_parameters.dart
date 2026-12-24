// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersSqsQueueParameters({
  /// Token used for deduplication of sent messages. This parameter applies only to FIFO (first-in-first-out) queues.
  final pulumi.Input<String?>? messageDeduplicationId,

  /// FIFO message group ID to use as the target.
  final pulumi.Input<String?>? messageGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageDeduplicationId': ?messageDeduplicationId,
      'messageGroupId': ?messageGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageDeduplicationId: pulumi.decodeOptionalInput(
        map['messageDeduplicationId'],
        pulumi.decodeString,
      ),
      messageGroupId: pulumi.decodeOptionalInput(
        map['messageGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
