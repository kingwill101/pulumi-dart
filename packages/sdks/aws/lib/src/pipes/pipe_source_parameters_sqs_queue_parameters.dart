// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeSourceParametersSqsQueueParameters({
  final pulumi.Input<int?>? batchSize,
  final pulumi.Input<int?>? maximumBatchingWindowInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchSize': ?batchSize,
      'maximumBatchingWindowInSeconds': ?maximumBatchingWindowInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      maximumBatchingWindowInSeconds: pulumi.decodeOptionalInput(
        map['maximumBatchingWindowInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
