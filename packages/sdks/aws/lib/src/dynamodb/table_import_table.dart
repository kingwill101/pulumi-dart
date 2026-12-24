// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_import_table_input_format_options.dart';
import 'table_import_table_s3_bucket_source.dart';

class const TableImportTable({
  /// Type of compression to be used on the input coming from the imported table.
  /// Valid values are `GZIP`, `ZSTD` and `NONE`.
  final pulumi.Input<String?>? inputCompressionType,

  /// The format of the source data.
  /// Valid values are `CSV`, `DYNAMODB_JSON`, and `ION`.
  required final pulumi.Input<String> inputFormat,

  /// Describe the format options for the data that was imported into the target table.
  /// There is one value, `csv`.
  /// See below.
  final pulumi.Input<TableImportTableInputFormatOptions?>? inputFormatOptions,

  /// Values for the S3 bucket the source file is imported from.
  /// See below.
  required final pulumi.Input<TableImportTableS3BucketSource> s3BucketSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputCompressionType': ?inputCompressionType,
      'inputFormat': inputFormat,
      'inputFormatOptions':
          ?pulumi.Input.mapOptionalInputValue<
            TableImportTableInputFormatOptions,
            Map<String, dynamic>
          >(inputFormatOptions, (value) => value.toMap()),
      's3BucketSource':
          pulumi.Input.mapInputValue<
            TableImportTableS3BucketSource,
            Map<String, dynamic>
          >(s3BucketSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputCompressionType: pulumi.decodeOptionalInput(
        map['inputCompressionType'],
        pulumi.decodeString,
      ),
      inputFormat: pulumi.decodeInput(map['inputFormat'], pulumi.decodeString),
      inputFormatOptions: pulumi.decodeOptionalObjectInput(
        map['inputFormatOptions'],
        TableImportTableInputFormatOptions.fromMap,
      ),
      s3BucketSource: pulumi.decodeObjectInput(
        map['s3BucketSource'],
        TableImportTableS3BucketSource.fromMap,
      ),
    );
  }
}
