// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingestion_destination_destination_configuration_audit_log_destination_firehose_stream.dart';
import 'ingestion_destination_destination_configuration_audit_log_destination_s3_bucket.dart';

class const IngestionDestinationDestinationConfigurationAuditLogDestination({
  /// Amazon Data Firehose delivery stream destination. See `destination_configuration.audit_log.destination.firehose_stream` Block below.
  final pulumi.Input<
    IngestionDestinationDestinationConfigurationAuditLogDestinationFirehoseStream?
  >?
  firehoseStream,

  /// Amazon S3 bucket destination. See `destination_configuration.audit_log.destination.s3_bucket` Block below.
  final pulumi.Input<
    IngestionDestinationDestinationConfigurationAuditLogDestinationS3Bucket?
  >?
  s3Bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firehoseStream':
          ?pulumi.Input.mapOptionalInputValue<
            IngestionDestinationDestinationConfigurationAuditLogDestinationFirehoseStream,
            Map<String, dynamic>
          >(firehoseStream, (value) => value.toMap()),
      's3Bucket':
          ?pulumi.Input.mapOptionalInputValue<
            IngestionDestinationDestinationConfigurationAuditLogDestinationS3Bucket,
            Map<String, dynamic>
          >(s3Bucket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firehoseStream: pulumi.decodeOptionalObjectInput(
        map['firehoseStream'],
        IngestionDestinationDestinationConfigurationAuditLogDestinationFirehoseStream
            .fromMap,
      ),
      s3Bucket: pulumi.decodeOptionalObjectInput(
        map['s3Bucket'],
        IngestionDestinationDestinationConfigurationAuditLogDestinationS3Bucket
            .fromMap,
      ),
    );
  }
}
