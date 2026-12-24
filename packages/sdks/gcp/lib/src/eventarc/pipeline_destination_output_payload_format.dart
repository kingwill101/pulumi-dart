// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_destination_output_payload_format_avro.dart';
import 'pipeline_destination_output_payload_format_protobuf.dart';

class const PipelineDestinationOutputPayloadFormat({
  /// The format of an AVRO message payload.
  /// Structure is documented below.
  final pulumi.Input<PipelineDestinationOutputPayloadFormatAvro?>? avro,

  /// The format of a JSON message payload.
  final pulumi.Input<Map<String, dynamic>?>? json,

  /// The format of a Protobuf message payload.
  /// Structure is documented below.
  final pulumi.Input<PipelineDestinationOutputPayloadFormatProtobuf?>? protobuf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avro':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineDestinationOutputPayloadFormatAvro,
            Map<String, dynamic>
          >(avro, (value) => value.toMap()),
      'json': ?json,
      'protobuf':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineDestinationOutputPayloadFormatProtobuf,
            Map<String, dynamic>
          >(protobuf, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avro: pulumi.decodeOptionalObjectInput(
        map['avro'],
        PipelineDestinationOutputPayloadFormatAvro.fromMap,
      ),
      json: pulumi.decodeOptionalInput(
        map['json'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      protobuf: pulumi.decodeOptionalObjectInput(
        map['protobuf'],
        PipelineDestinationOutputPayloadFormatProtobuf.fromMap,
      ),
    );
  }
}
