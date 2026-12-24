// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_elasticsearch_configuration_processing_configuration_processor.dart';

class const FirehoseDeliveryStreamElasticsearchConfigurationProcessingConfiguration({
  /// Enables or disables data processing.
  final pulumi.Input<bool?>? enabled,

  /// Data processors as multiple blocks. See `processors` block below for details.
  final pulumi.Input<
    List<
      FirehoseDeliveryStreamElasticsearchConfigurationProcessingConfigurationProcessor
    >?
  >?
  processors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'processors':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FirehoseDeliveryStreamElasticsearchConfigurationProcessingConfigurationProcessor
            >,
            List<Map<String, dynamic>>
          >(
            processors,
            (value) =>
                pulumi.Input.encodeList<
                  FirehoseDeliveryStreamElasticsearchConfigurationProcessingConfigurationProcessor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      processors: pulumi.decodeOptionalInput(
        map['processors'],
        (value) => pulumi.decodeObjectList(
          value,
          FirehoseDeliveryStreamElasticsearchConfigurationProcessingConfigurationProcessor
              .fromMap,
        ),
      ),
    );
  }
}
