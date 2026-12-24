// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_replication_configuration_rule_delete_marker_replication.dart';
import 'get_bucket_replication_configuration_rule_destination.dart';
import 'get_bucket_replication_configuration_rule_existing_object_replication.dart';
import 'get_bucket_replication_configuration_rule_filter.dart';
import 'get_bucket_replication_configuration_rule_source_selection_criteria.dart';

class const GetBucketReplicationConfigurationRule({
  /// Configuration block that specifies whether delete markers are replicated. See `deleteMarkerReplication` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleDeleteMarkerReplication>
  >
  deleteMarkerReplications,

  /// Configuration block that specifies the destination for the rule. See `destination` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleDestination>
  >
  destinations,

  /// Configuration block that specifies replication of existing objects. See `existingObjectReplication` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleExistingObjectReplication>
  >
  existingObjectReplications,

  /// Configuration block that identifies the subset of objects to which the rule applies. See `filter` Block below.
  required final pulumi.Input<List<GetBucketReplicationConfigurationRuleFilter>>
  filters,

  /// Unique identifier for the rule.
  required final pulumi.Input<String> id,

  /// Object key name prefix that identifies the subset of objects to which the rule applies.
  required final pulumi.Input<String> prefix,

  /// Priority associated with the rule.
  required final pulumi.Input<int> priority,

  /// Configuration block that specifies special object selection criteria. See `sourceSelectionCriteria` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleSourceSelectionCriteria>
  >
  sourceSelectionCriterias,

  /// Whether Amazon S3 replicates objects created with server-side encryption using an AWS KMS key stored in KMS.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteMarkerReplications':
          pulumi.Input.mapInputValue<
            List<GetBucketReplicationConfigurationRuleDeleteMarkerReplication>,
            List<Map<String, dynamic>>
          >(
            deleteMarkerReplications,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleDeleteMarkerReplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinations':
          pulumi.Input.mapInputValue<
            List<GetBucketReplicationConfigurationRuleDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'existingObjectReplications':
          pulumi.Input.mapInputValue<
            List<
              GetBucketReplicationConfigurationRuleExistingObjectReplication
            >,
            List<Map<String, dynamic>>
          >(
            existingObjectReplications,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleExistingObjectReplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filters':
          pulumi.Input.mapInputValue<
            List<GetBucketReplicationConfigurationRuleFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'prefix': prefix,
      'priority': priority,
      'sourceSelectionCriterias':
          pulumi.Input.mapInputValue<
            List<GetBucketReplicationConfigurationRuleSourceSelectionCriteria>,
            List<Map<String, dynamic>>
          >(
            sourceSelectionCriterias,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleSourceSelectionCriteria,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteMarkerReplications: pulumi.decodeInput(
        map['deleteMarkerReplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleDeleteMarkerReplication.fromMap,
        ),
      ),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleDestination.fromMap,
        ),
      ),
      existingObjectReplications: pulumi.decodeInput(
        map['existingObjectReplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleExistingObjectReplication
              .fromMap,
        ),
      ),
      filters: pulumi.decodeInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleFilter.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      sourceSelectionCriterias: pulumi.decodeInput(
        map['sourceSelectionCriterias'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleSourceSelectionCriteria.fromMap,
        ),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
