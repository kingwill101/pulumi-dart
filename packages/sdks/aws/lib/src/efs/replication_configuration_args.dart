// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_configuration_destination.dart';

/// {@template pulumi_efs_replication_configuration_replication_configuration_args_doc}
/// The set of arguments for ReplicationConfiguration.
/// {@endtemplate}
/// {@macro pulumi_efs_replication_configuration_replication_configuration_args_doc}
class const ReplicationConfigurationArgs({
  /// A destination configuration block (documented below).
  required final pulumi.Input<ReplicationConfigurationDestination> destination,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the file system that is to be replicated.
  required final pulumi.Input<String> sourceFileSystemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            ReplicationConfigurationDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'region': ?region,
      'sourceFileSystemId': sourceFileSystemId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ReplicationConfigurationDestination.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceFileSystemId: pulumi.decodeInput(
        map['sourceFileSystemId'],
        pulumi.decodeString,
      ),
    );
  }
}
