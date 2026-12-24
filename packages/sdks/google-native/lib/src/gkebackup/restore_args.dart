// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkebackup_v1_restore_args_doc}
/// The set of arguments for Restore.
/// {@endtemplate}
/// {@macro pulumi_gkebackup_v1_restore_args_doc}
class const RestoreArgs({
  /// Immutable. A reference to the Backup used as the source from which this Restore will restore. Note that this Backup must be a sub-resource of the RestorePlan's backup_plan. Format: `projects/*/locations/*/backupPlans/*/backups/*`.
  required final pulumi.Input<String> backup,

  /// User specified descriptive string for this Restore.
  final pulumi.Input<String?>? description,

  /// A set of custom labels supplied by user.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Required. The client-provided short name for the Restore resource. This name must: - be between 1 and 63 characters long (inclusive) - consist of only lower-case ASCII letters, numbers, and dashes - start with a lower-case letter - end with a lower-case letter or number - be unique within the set of Restores in this RestorePlan.
  required final pulumi.Input<String> restoreId,
  required final pulumi.Input<String> restorePlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup': backup,
      'description': ?description,
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'restoreId': restoreId,
      'restorePlanId': restorePlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeInput(map['backup'], pulumi.decodeString),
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
      restoreId: pulumi.decodeInput(map['restoreId'], pulumi.decodeString),
      restorePlanId: pulumi.decodeInput(
        map['restorePlanId'],
        pulumi.decodeString,
      ),
    );
  }
}
