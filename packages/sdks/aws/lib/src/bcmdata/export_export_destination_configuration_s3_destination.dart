// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_export_destination_configuration_s3_destination_s3_output_configuration.dart';

class const ExportExportDestinationConfigurationS3Destination({
  /// Name of the Amazon S3 bucket used as the destination of a data export file.
  required final pulumi.Input<String> s3Bucket,

  /// AWS account ID of the bucket owner. Set this for cross-account S3 delivery.
  final pulumi.Input<String?>? s3BucketOwner,

  /// Output configuration for the data export. See the `s3OutputConfigurations` block below.
  final pulumi.Input<
    List<
      ExportExportDestinationConfigurationS3DestinationS3OutputConfiguration
    >?
  >?
  s3OutputConfigurations,

  /// S3 path prefix you want prepended to the name of your data export.
  required final pulumi.Input<String> s3Prefix,

  /// S3 bucket region.
  required final pulumi.Input<String> s3Region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Bucket': s3Bucket,
      's3BucketOwner': ?s3BucketOwner,
      's3OutputConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ExportExportDestinationConfigurationS3DestinationS3OutputConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            s3OutputConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ExportExportDestinationConfigurationS3DestinationS3OutputConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      's3Prefix': s3Prefix,
      's3Region': s3Region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Bucket: pulumi.decodeInput(map['s3Bucket'], pulumi.decodeString),
      s3BucketOwner: pulumi.decodeOptionalInput(
        map['s3BucketOwner'],
        pulumi.decodeString,
      ),
      s3OutputConfigurations: pulumi.decodeOptionalInput(
        map['s3OutputConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ExportExportDestinationConfigurationS3DestinationS3OutputConfiguration
              .fromMap,
        ),
      ),
      s3Prefix: pulumi.decodeInput(map['s3Prefix'], pulumi.decodeString),
      s3Region: pulumi.decodeInput(map['s3Region'], pulumi.decodeString),
    );
  }
}
