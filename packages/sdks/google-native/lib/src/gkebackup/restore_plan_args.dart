// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_config.dart';

/// {@template pulumi_gkebackup_v1_restore_plan_args_doc}
/// The set of arguments for RestorePlan.
/// {@endtemplate}
/// {@macro pulumi_gkebackup_v1_restore_plan_args_doc}
class const RestorePlanArgs({
  /// Immutable. A reference to the BackupPlan from which Backups may be used as the source for Restores created via this RestorePlan. Format: `projects/*/locations/*/backupPlans/*`.
  required final pulumi.Input<String> backupPlan,

  /// Immutable. The target cluster into which Restores created via this RestorePlan will restore data. NOTE: the cluster's region must be the same as the RestorePlan. Valid formats: - `projects/*/locations/*/clusters/*` - `projects/*/zones/*/clusters/*`
  required final pulumi.Input<String> cluster,

  /// Optional. User specified descriptive string for this RestorePlan.
  final pulumi.Input<String?>? description,

  /// Optional. A set of custom labels supplied by user.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Configuration of Restores created via this RestorePlan.
  required final pulumi.Input<RestoreConfig> restoreConfig,

  /// Required. The client-provided short name for the RestorePlan resource. This name must: - be between 1 and 63 characters long (inclusive) - consist of only lower-case ASCII letters, numbers, and dashes - start with a lower-case letter - end with a lower-case letter or number - be unique within the set of RestorePlans in this location
  required final pulumi.Input<String> restorePlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPlan': backupPlan,
      'cluster': cluster,
      'description': ?description,
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'restoreConfig':
          pulumi.Input.mapInputValue<RestoreConfig, Map<String, dynamic>>(
            restoreConfig,
            (value) => value.toMap(),
          ),
      'restorePlanId': restorePlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPlan: pulumi.decodeInput(map['backupPlan'], pulumi.decodeString),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      restoreConfig: pulumi.decodeObjectInput(
        map['restoreConfig'],
        RestoreConfig.fromMap,
      ),
      restorePlanId: pulumi.decodeInput(
        map['restorePlanId'],
        pulumi.decodeString,
      ),
    );
  }
}
