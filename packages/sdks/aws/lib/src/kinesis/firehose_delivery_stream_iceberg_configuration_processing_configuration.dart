// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_iceberg_configuration_processing_configuration_processor.dart';

class const FirehoseDeliveryStreamIcebergConfigurationProcessingConfiguration({
  /// Enables or disables data processing.
  final pulumi.Input<bool?>? enabled,

  /// Data processors as multiple blocks. See `processors` block below for details.
  final pulumi.Input<
    List<
      FirehoseDeliveryStreamIcebergConfigurationProcessingConfigurationProcessor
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
              FirehoseDeliveryStreamIcebergConfigurationProcessingConfigurationProcessor
            >,
            List<Map<String, dynamic>>
          >(
            processors,
            (value) =>
                pulumi.Input.encodeList<
                  FirehoseDeliveryStreamIcebergConfigurationProcessingConfigurationProcessor,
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
          FirehoseDeliveryStreamIcebergConfigurationProcessingConfigurationProcessor
              .fromMap,
        ),
      ),
    );
  }
}
