// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_hive_options_storage_descriptor_serde_info.dart';

class const TableHiveOptionsStorageDescriptor({
  /// The fully qualified Java class name of the input format.
  final pulumi.Input<String?>? inputFormat,

  /// Cloud Storage folder URI where the table data is stored, starting with "gs://".
  final pulumi.Input<String?>? locationUri,

  /// The fully qualified Java class name of the output format.
  final pulumi.Input<String?>? outputFormat,

  /// Serializer and deserializer information.
  /// Structure is documented below.
  final pulumi.Input<TableHiveOptionsStorageDescriptorSerdeInfo?>? serdeInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputFormat': ?inputFormat,
      'locationUri': ?locationUri,
      'outputFormat': ?outputFormat,
      'serdeInfo':
          ?pulumi.Input.mapOptionalInputValue<
            TableHiveOptionsStorageDescriptorSerdeInfo,
            Map<String, dynamic>
          >(serdeInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputFormat: pulumi.decodeOptionalInput(
        map['inputFormat'],
        pulumi.decodeString,
      ),
      locationUri: pulumi.decodeOptionalInput(
        map['locationUri'],
        pulumi.decodeString,
      ),
      outputFormat: pulumi.decodeOptionalInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
      serdeInfo: pulumi.decodeOptionalObjectInput(
        map['serdeInfo'],
        TableHiveOptionsStorageDescriptorSerdeInfo.fromMap,
      ),
    );
  }
}
