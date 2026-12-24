// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_configuration_replication_configuration_rule_destination.dart';
import 'replication_configuration_replication_configuration_rule_repository_filter.dart';

class const ReplicationConfigurationReplicationConfigurationRule({
  /// the details of a replication destination. A maximum of 25 are allowed per `rule`. See Destination.
  required final pulumi.Input<
    List<ReplicationConfigurationReplicationConfigurationRuleDestination>
  >
  destinations,

  /// filters for a replication rule. See Repository Filter.
  final pulumi.Input<
    List<ReplicationConfigurationReplicationConfigurationRuleRepositoryFilter>?
  >?
  repositoryFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          pulumi.Input.mapInputValue<
            List<
              ReplicationConfigurationReplicationConfigurationRuleDestination
            >,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicationConfigurationReplicationConfigurationRuleDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'repositoryFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReplicationConfigurationReplicationConfigurationRuleRepositoryFilter
            >,
            List<Map<String, dynamic>>
          >(
            repositoryFilters,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicationConfigurationReplicationConfigurationRuleRepositoryFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicationConfigurationReplicationConfigurationRuleDestination
              .fromMap,
        ),
      ),
      repositoryFilters: pulumi.decodeOptionalInput(
        map['repositoryFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicationConfigurationReplicationConfigurationRuleRepositoryFilter
              .fromMap,
        ),
      ),
    );
  }
}
