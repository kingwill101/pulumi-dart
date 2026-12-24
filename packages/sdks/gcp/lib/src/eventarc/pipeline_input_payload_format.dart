// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_input_payload_format_avro.dart';
import 'pipeline_input_payload_format_protobuf.dart';

class const PipelineInputPayloadFormat({
  /// The format of an AVRO message payload.
  /// Structure is documented below.
  final pulumi.Input<PipelineInputPayloadFormatAvro?>? avro,

  /// The format of a JSON message payload.
  final pulumi.Input<Map<String, dynamic>?>? json,

  /// The format of a Protobuf message payload.
  /// Structure is documented below.
  final pulumi.Input<PipelineInputPayloadFormatProtobuf?>? protobuf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avro':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineInputPayloadFormatAvro,
            Map<String, dynamic>
          >(avro, (value) => value.toMap()),
      'json': ?json,
      'protobuf':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineInputPayloadFormatProtobuf,
            Map<String, dynamic>
          >(protobuf, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avro: pulumi.decodeOptionalObjectInput(
        map['avro'],
        PipelineInputPayloadFormatAvro.fromMap,
      ),
      json: pulumi.decodeOptionalInput(
        map['json'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      protobuf: pulumi.decodeOptionalObjectInput(
        map['protobuf'],
        PipelineInputPayloadFormatProtobuf.fromMap,
      ),
    );
  }
}
