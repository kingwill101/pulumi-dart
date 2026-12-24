// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_configuration_destination.dart';

/// Input properties used for looking up and filtering ReplicationConfiguration resources.
class const ReplicationConfigurationState({
  /// When the replication configuration was created.
  /// * `destination[0].file_system_id` - The fs ID of the replica.
  /// * `destination[0].status` - The status of the replication.
  final pulumi.Input<String?>? creationTime,

  /// A destination configuration block (documented below).
  final pulumi.Input<ReplicationConfigurationDestination?>? destination,

  /// ARN of the original source Amazon EFS file system in the replication configuration.
  final pulumi.Input<String?>? originalSourceFileSystemArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the current source file system in the replication configuration.
  final pulumi.Input<String?>? sourceFileSystemArn,

  /// The ID of the file system that is to be replicated.
  final pulumi.Input<String?>? sourceFileSystemId,

  /// The AWS Region in which the source Amazon EFS file system is located.
  final pulumi.Input<String?>? sourceFileSystemRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': ?creationTime,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationConfigurationDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'originalSourceFileSystemArn': ?originalSourceFileSystemArn,
      'region': ?region,
      'sourceFileSystemArn': ?sourceFileSystemArn,
      'sourceFileSystemId': ?sourceFileSystemId,
      'sourceFileSystemRegion': ?sourceFileSystemRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        ReplicationConfigurationDestination.fromMap,
      ),
      originalSourceFileSystemArn: pulumi.decodeOptionalInput(
        map['originalSourceFileSystemArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceFileSystemArn: pulumi.decodeOptionalInput(
        map['sourceFileSystemArn'],
        pulumi.decodeString,
      ),
      sourceFileSystemId: pulumi.decodeOptionalInput(
        map['sourceFileSystemId'],
        pulumi.decodeString,
      ),
      sourceFileSystemRegion: pulumi.decodeOptionalInput(
        map['sourceFileSystemRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
