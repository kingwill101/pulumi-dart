// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_replication_config_rule_delete_marker_replication.dart';
import 'bucket_replication_config_rule_destination.dart';
import 'bucket_replication_config_rule_existing_object_replication.dart';
import 'bucket_replication_config_rule_filter.dart';
import 'bucket_replication_config_rule_source_selection_criteria.dart';

class const BucketReplicationConfigRule({
  /// Whether delete markers are replicated. This argument is only valid with V2 replication configurations (i.e., when `filter` is used)documented below.
  final pulumi.Input<BucketReplicationConfigRuleDeleteMarkerReplication?>?
  deleteMarkerReplication,

  /// Destination for the rule. See below.
  required final pulumi.Input<BucketReplicationConfigRuleDestination>
  destination,

  /// Replicate existing objects in the source bucket according to the rule configurations. See below.
  final pulumi.Input<BucketReplicationConfigRuleExistingObjectReplication?>?
  existingObjectReplication,

  /// Filter that identifies subset of objects to which the replication rule applies. See below. If not specified, the `rule` will default to using `prefix`.
  final pulumi.Input<BucketReplicationConfigRuleFilter?>? filter,

  /// Unique identifier for the rule. Must be less than or equal to 255 characters in length.
  final pulumi.Input<String?>? id,

  /// Object key name prefix identifying one or more objects to which the rule applies. Must be less than or equal to 1024 characters in length. Defaults to an empty string (`""`) if `filter` is not specified.
  final pulumi.Input<String?>? prefix,

  /// Priority associated with the rule. Priority should only be set if `filter` is configured. If not provided, defaults to `0`. Priority must be unique between multiple rules.
  final pulumi.Input<int?>? priority,

  /// Special object selection criteria. See below.
  final pulumi.Input<BucketReplicationConfigRuleSourceSelectionCriteria?>?
  sourceSelectionCriteria,

  /// Status of the rule. Either `"Enabled"` or `"Disabled"`. The rule is ignored if status is not "Enabled".
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteMarkerReplication':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigRuleDeleteMarkerReplication,
            Map<String, dynamic>
          >(deleteMarkerReplication, (value) => value.toMap()),
      'destination':
          pulumi.Input.mapInputValue<
            BucketReplicationConfigRuleDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'existingObjectReplication':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigRuleExistingObjectReplication,
            Map<String, dynamic>
          >(existingObjectReplication, (value) => value.toMap()),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigRuleFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': ?id,
      'prefix': ?prefix,
      'priority': ?priority,
      'sourceSelectionCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigRuleSourceSelectionCriteria,
            Map<String, dynamic>
          >(sourceSelectionCriteria, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteMarkerReplication: pulumi.decodeOptionalObjectInput(
        map['deleteMarkerReplication'],
        BucketReplicationConfigRuleDeleteMarkerReplication.fromMap,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        BucketReplicationConfigRuleDestination.fromMap,
      ),
      existingObjectReplication: pulumi.decodeOptionalObjectInput(
        map['existingObjectReplication'],
        BucketReplicationConfigRuleExistingObjectReplication.fromMap,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        BucketReplicationConfigRuleFilter.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      sourceSelectionCriteria: pulumi.decodeOptionalObjectInput(
        map['sourceSelectionCriteria'],
        BucketReplicationConfigRuleSourceSelectionCriteria.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
