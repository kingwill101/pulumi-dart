// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Concurrent publishing configuration.
class ConcurrencyConfigurationResponse {
  /// Size of the queue for log batches.
  final pulumi.Input<int?>? batchQueueSize;

  /// Number of parallel workers processing the log queues.
  final pulumi.Input<int?>? workerCount;

  /// Creates a new [ConcurrencyConfigurationResponse].
  /// [batchQueueSize] Size of the queue for log batches.
  /// [workerCount] Number of parallel workers processing the log queues.
  new({pulumi.Input<int?>? batchQueueSize, pulumi.Input<int?>? workerCount})
    : batchQueueSize = batchQueueSize ?? pulumi.Input.fromValue(100),
      workerCount = workerCount ?? pulumi.Input.fromValue(4);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchQueueSize': ?batchQueueSize,
      'workerCount': ?workerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchQueueSize: pulumi.decodeOptionalInput(
        map['batchQueueSize'],
        pulumi.decodeInt,
      ),
      workerCount: pulumi.decodeOptionalInput(
        map['workerCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
