// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_external_catalog_table_option_storage_descriptor_serde_info.dart';

class const GetTableExternalCatalogTableOptionStorageDescriptor({
  /// Specifies the fully qualified class name of the InputFormat (e.g. "org.apache.hadoop.hive.ql.io.orc.OrcInputFormat"). The maximum length is 128 characters.
  required final pulumi.Input<String> inputFormat,

  /// The physical location of the table (e.g. 'gs://spark-dataproc-data/pangea-data/case_sensitive/' or 'gs://spark-dataproc-data/pangea-data/*'). The maximum length is 2056 bytes.
  required final pulumi.Input<String> locationUri,

  /// Specifies the fully qualified class name of the OutputFormat (e.g. "org.apache.hadoop.hive.ql.io.orc.OrcOutputFormat"). The maximum length is 128 characters.
  required final pulumi.Input<String> outputFormat,

  /// Serializer and deserializer information.
  required final pulumi.Input<
    List<GetTableExternalCatalogTableOptionStorageDescriptorSerdeInfo>
  >
  serdeInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputFormat': inputFormat,
      'locationUri': locationUri,
      'outputFormat': outputFormat,
      'serdeInfos':
          pulumi.Input.mapInputValue<
            List<GetTableExternalCatalogTableOptionStorageDescriptorSerdeInfo>,
            List<Map<String, dynamic>>
          >(
            serdeInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableExternalCatalogTableOptionStorageDescriptorSerdeInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputFormat: pulumi.decodeInput(map['inputFormat'], pulumi.decodeString),
      locationUri: pulumi.decodeInput(map['locationUri'], pulumi.decodeString),
      outputFormat: pulumi.decodeInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
      serdeInfos: pulumi.decodeInput(
        map['serdeInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableExternalCatalogTableOptionStorageDescriptorSerdeInfo.fromMap,
        ),
      ),
    );
  }
}
