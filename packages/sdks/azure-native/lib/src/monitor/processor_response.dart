// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_processor_response.dart';

/// Processor Info.
class const ProcessorResponse({
  /// Batch processor configurations.
  final pulumi.Input<BatchProcessorResponse?>? batch,

  /// The name of processor.
  required final pulumi.Input<String> name,

  /// The type of processor.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batch':
          ?pulumi.Input.mapOptionalInputValue<
            BatchProcessorResponse,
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
        BatchProcessorResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
