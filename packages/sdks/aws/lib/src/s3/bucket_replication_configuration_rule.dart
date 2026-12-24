// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_replication_configuration_rule_destination.dart';
import 'bucket_replication_configuration_rule_filter.dart';
import 'bucket_replication_configuration_rule_source_selection_criteria.dart';

class const BucketReplicationConfigurationRule({
  /// Whether delete markers are replicated. The only valid value is `Enabled`. To disable, omit this argument. This argument is only valid with V2 replication configurations (i.e., when `filter` is used).
  final pulumi.Input<String?>? deleteMarkerReplicationStatus,

  /// Destination for the rule. See `destination` Block below for details.
  required final pulumi.Input<BucketReplicationConfigurationRuleDestination>
  destination,

  /// Filter that identifies subset of objects to which the replication rule applies. See `filter` Block below for details.
  final pulumi.Input<BucketReplicationConfigurationRuleFilter?>? filter,

  /// Unique identifier for the rule. Must be less than or equal to 255 characters in length.
  final pulumi.Input<String?>? id,

  /// Object keyname prefix identifying one or more objects to which the rule applies. Must be less than or equal to 1024 characters in length.
  final pulumi.Input<String?>? prefix,

  /// Priority associated with the rule. Priority should only be set if `filter` is configured. If not provided, defaults to `0`. Priority must be unique between multiple rules.
  final pulumi.Input<int?>? priority,

  /// Special object selection criteria. See `sourceSelectionCriteria` Block below for details.
  final pulumi.Input<
    BucketReplicationConfigurationRuleSourceSelectionCriteria?
  >?
  sourceSelectionCriteria,

  /// Status of the rule. Either `Enabled` or `Disabled`. The rule is ignored if status is not Enabled.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteMarkerReplicationStatus': ?deleteMarkerReplicationStatus,
      'destination':
          pulumi.Input.mapInputValue<
            BucketReplicationConfigurationRuleDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigurationRuleFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': ?id,
      'prefix': ?prefix,
      'priority': ?priority,
      'sourceSelectionCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigurationRuleSourceSelectionCriteria,
            Map<String, dynamic>
          >(sourceSelectionCriteria, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteMarkerReplicationStatus: pulumi.decodeOptionalInput(
        map['deleteMarkerReplicationStatus'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        BucketReplicationConfigurationRuleDestination.fromMap,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        BucketReplicationConfigurationRuleFilter.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      sourceSelectionCriteria: pulumi.decodeOptionalObjectInput(
        map['sourceSelectionCriteria'],
        BucketReplicationConfigurationRuleSourceSelectionCriteria.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
