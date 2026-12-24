// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_data_sync_s3_destination_destination_data_sharing.dart';

class const ResourceDataSyncS3Destination({
  /// Name of S3 bucket where the aggregated data is stored.
  required final pulumi.Input<String> bucketName,

  /// Enables destination data sharing.
  /// See `destinationDataSharing` below.
  final pulumi.Input<ResourceDataSyncS3DestinationDestinationDataSharing?>?
  destinationDataSharing,

  /// ARN of an encryption key for a destination in Amazon S3.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Prefix for the bucket.
  final pulumi.Input<String?>? prefix,

  /// Region with the bucket targeted by the Resource Data Sync.
  required final pulumi.Input<String> region,

  /// A supported sync format. Only JsonSerDe is currently supported. Defaults to JsonSerDe.
  final pulumi.Input<String?>? syncFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'destinationDataSharing':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceDataSyncS3DestinationDestinationDataSharing,
            Map<String, dynamic>
          >(destinationDataSharing, (value) => value.toMap()),
      'kmsKeyArn': ?kmsKeyArn,
      'prefix': ?prefix,
      'region': region,
      'syncFormat': ?syncFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      destinationDataSharing: pulumi.decodeOptionalObjectInput(
        map['destinationDataSharing'],
        ResourceDataSyncS3DestinationDestinationDataSharing.fromMap,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      syncFormat: pulumi.decodeOptionalInput(
        map['syncFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
