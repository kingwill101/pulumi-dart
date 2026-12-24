// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_data_sync_s3_destination.dart';

/// {@template pulumi_ssm_resource_data_sync_resource_data_sync_args_doc}
/// The set of arguments for ResourceDataSync.
/// {@endtemplate}
/// {@macro pulumi_ssm_resource_data_sync_resource_data_sync_args_doc}
class const ResourceDataSyncArgs({
  /// Name for the configuration.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Amazon S3 configuration details for the sync.
  required final pulumi.Input<ResourceDataSyncS3Destination> s3Destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      's3Destination':
          pulumi.Input.mapInputValue<
            ResourceDataSyncS3Destination,
            Map<String, dynamic>
          >(s3Destination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3Destination: pulumi.decodeObjectInput(
        map['s3Destination'],
        ResourceDataSyncS3Destination.fromMap,
      ),
    );
  }
}
