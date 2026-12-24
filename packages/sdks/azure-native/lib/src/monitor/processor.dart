// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_processor.dart';

/// Processor Info.
class const Processor({
  /// Batch processor configurations.
  final pulumi.Input<BatchProcessor?>? batch,

  /// The name of processor.
  required final pulumi.Input<String> name,

  /// The type of processor.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batch':
          ?pulumi.Input.mapOptionalInputValue<
            BatchProcessor,
            Map<String, dynamic>
          >(batch, (value) => value.toMap()),
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batch: pulumi.decodeOptionalObjectInput(
        map['batch'],
        BatchProcessor.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
