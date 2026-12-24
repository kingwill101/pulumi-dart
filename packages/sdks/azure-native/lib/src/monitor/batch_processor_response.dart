// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Batch processor.
class BatchProcessorResponse {
  /// Size of the batch.
  final pulumi.Input<int?>? batchSize;

  /// Timeout in milliseconds.
  final pulumi.Input<int?>? timeout;

  /// Creates a new [BatchProcessorResponse].
  /// [batchSize] Size of the batch.
  /// [timeout] Timeout in milliseconds.
  new({pulumi.Input<int?>? batchSize, pulumi.Input<int?>? timeout})
    : batchSize = batchSize ?? pulumi.Input.fromValue(8192),
      timeout = timeout ?? pulumi.Input.fromValue(200);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'batchSize': ?batchSize, 'timeout': ?timeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
    );
  }
}
