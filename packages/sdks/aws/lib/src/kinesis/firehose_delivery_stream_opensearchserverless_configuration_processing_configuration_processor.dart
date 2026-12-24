// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_opensearchserverless_configuration_processing_configuration_processor_parameter.dart';

class const FirehoseDeliveryStreamOpensearchserverlessConfigurationProcessingConfigurationProcessor({
  /// Processor parameters as multiple blocks. See `parameters` block below for details.
  final pulumi.Input<
    List<
      FirehoseDeliveryStreamOpensearchserverlessConfigurationProcessingConfigurationProcessorParameter
    >?
  >?
  parameters,

  /// Type of processor. Valid Values: `RecordDeAggregation`, `Lambda`, `MetadataExtraction`, `AppendDelimiterToRecord`, `Decompression`, `CloudWatchLogProcessing`. Validation is done against [AWS SDK constants](https://pkg.go.dev/github.com/aws/aws-sdk-go-v2/service/firehose/types#ProcessorType); so values not explicitly listed may also work.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FirehoseDeliveryStreamOpensearchserverlessConfigurationProcessingConfigurationProcessorParameter
            >,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  FirehoseDeliveryStreamOpensearchserverlessConfigurationProcessingConfigurationProcessorParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          FirehoseDeliveryStreamOpensearchserverlessConfigurationProcessingConfigurationProcessorParameter
              .fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
