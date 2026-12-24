// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_external_catalog_table_options_storage_descriptor_serde_info.dart';

class const TableExternalCatalogTableOptionsStorageDescriptor({
  /// Specifies the fully qualified class name of the
  /// InputFormat (e.g. "org.apache.hadoop.hive.ql.io.orc.OrcInputFormat"). The
  /// maximum length is 128 characters.
  final pulumi.Input<String?>? inputFormat,

  /// The physical location of the table (e.g.
  /// 'gs://spark-dataproc-data/pangea-data/case_sensitive/' or
  /// 'gs://spark-dataproc-data/pangea-data/*'). The maximum length is 2056 bytes.
  final pulumi.Input<String?>? locationUri,

  /// Specifies the fully qualified class name of the
  /// OutputFormat (e.g. "org.apache.hadoop.hive.ql.io.orc.OrcOutputFormat"). The
  /// maximum length is 128 characters.
  final pulumi.Input<String?>? outputFormat,

  /// Serializer and deserializer information. Structure
  /// is documented below.
  final pulumi.Input<
    TableExternalCatalogTableOptionsStorageDescriptorSerdeInfo?
  >?
  serdeInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputFormat': ?inputFormat,
      'locationUri': ?locationUri,
      'outputFormat': ?outputFormat,
      'serdeInfo':
          ?pulumi.Input.mapOptionalInputValue<
            TableExternalCatalogTableOptionsStorageDescriptorSerdeInfo,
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
        TableExternalCatalogTableOptionsStorageDescriptorSerdeInfo.fromMap,
      ),
    );
  }
}
