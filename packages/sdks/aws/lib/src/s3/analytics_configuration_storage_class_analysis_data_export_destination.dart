// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_configuration_storage_class_analysis_data_export_destination_s3_bucket_destination.dart';

class const AnalyticsConfigurationStorageClassAnalysisDataExportDestination({
  /// Analytics data export currently only supports an S3 bucket destination (documented below).
  required final pulumi.Input<
    AnalyticsConfigurationStorageClassAnalysisDataExportDestinationS3BucketDestination
  >
  s3BucketDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3BucketDestination':
          pulumi.Input.mapInputValue<
            AnalyticsConfigurationStorageClassAnalysisDataExportDestinationS3BucketDestination,
            Map<String, dynamic>
          >(s3BucketDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3BucketDestination: pulumi.decodeObjectInput(
        map['s3BucketDestination'],
        AnalyticsConfigurationStorageClassAnalysisDataExportDestinationS3BucketDestination
            .fromMap,
      ),
    );
  }
}
