// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializerParquetSerDe({
  /// Hadoop Distributed File System (HDFS) block size. This is useful if you intend to copy the data from Amazon S3 to HDFS before querying. The default is 256 MiB and the minimum is 64 MiB. Kinesis Data Firehose uses this value for padding calculations.
  final pulumi.Input<int?>? blockSizeBytes,

  /// Compression code to use over data blocks. The possible values are `UNCOMPRESSED`, `SNAPPY`, and `GZIP`, with the default being `SNAPPY`. Use `SNAPPY` for higher decompression speed. Use `GZIP` if the compression ratio is more important than speed.
  final pulumi.Input<String?>? compression,

  /// Whether to enable dictionary compression.
  final pulumi.Input<bool?>? enableDictionaryCompression,

  /// Maximum amount of padding to apply. This is useful if you intend to copy the data from Amazon S3 to HDFS before querying. The default is `0`.
  final pulumi.Input<int?>? maxPaddingBytes,

  /// Parquet page size. Column chunks are divided into pages. A page is conceptually an indivisible unit (in terms of compression and encoding). The minimum value is 64 KiB and the default is 1 MiB.
  final pulumi.Input<int?>? pageSizeBytes,

  /// Version of row format to output. The possible values are `V1` and `V2`. The default is `V1`.
  final pulumi.Input<String?>? writerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockSizeBytes': ?blockSizeBytes,
      'compression': ?compression,
      'enableDictionaryCompression': ?enableDictionaryCompression,
      'maxPaddingBytes': ?maxPaddingBytes,
      'pageSizeBytes': ?pageSizeBytes,
      'writerVersion': ?writerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockSizeBytes: pulumi.decodeOptionalInput(
        map['blockSizeBytes'],
        pulumi.decodeInt,
      ),
      compression: pulumi.decodeOptionalInput(
        map['compression'],
        pulumi.decodeString,
      ),
      enableDictionaryCompression: pulumi.decodeOptionalInput(
        map['enableDictionaryCompression'],
        pulumi.decodeBool,
      ),
      maxPaddingBytes: pulumi.decodeOptionalInput(
        map['maxPaddingBytes'],
        pulumi.decodeInt,
      ),
      pageSizeBytes: pulumi.decodeOptionalInput(
        map['pageSizeBytes'],
        pulumi.decodeInt,
      ),
      writerVersion: pulumi.decodeOptionalInput(
        map['writerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
