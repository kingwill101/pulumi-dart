// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_configuration_replication_configuration.dart';

/// Input properties used for looking up and filtering ReplicationConfiguration resources.
class const ReplicationConfigurationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The registry ID where the replication configuration was created.
  final pulumi.Input<String?>? registryId,

  /// Replication configuration for a registry. See Replication Configuration.
  final pulumi.Input<ReplicationConfigurationReplicationConfiguration?>?
  replicationConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'registryId': ?registryId,
      'replicationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationConfigurationReplicationConfiguration,
            Map<String, dynamic>
          >(replicationConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryId: pulumi.decodeOptionalInput(
        map['registryId'],
        pulumi.decodeString,
      ),
      replicationConfiguration: pulumi.decodeOptionalObjectInput(
        map['replicationConfiguration'],
        ReplicationConfigurationReplicationConfiguration.fromMap,
      ),
    );
  }
}
