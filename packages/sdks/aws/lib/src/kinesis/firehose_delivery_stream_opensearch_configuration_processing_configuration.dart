// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_opensearch_configuration_processing_configuration_processor.dart';

class const FirehoseDeliveryStreamOpensearchConfigurationProcessingConfiguration({
  /// Enables or disables data processing.
  final pulumi.Input<bool?>? enabled,

  /// Data processors as multiple blocks. See `processors` block below for details.
  final pulumi.Input<
    List<
      FirehoseDeliveryStreamOpensearchConfigurationProcessingConfigurationProcessor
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
              FirehoseDeliveryStreamOpensearchConfigurationProcessingConfigurationProcessor
            >,
            List<Map<String, dynamic>>
          >(
            processors,
            (value) =>
                pulumi.Input.encodeList<
                  FirehoseDeliveryStreamOpensearchConfigurationProcessingConfigurationProcessor,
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
          FirehoseDeliveryStreamOpensearchConfigurationProcessingConfigurationProcessor
              .fromMap,
        ),
      ),
    );
  }
}
