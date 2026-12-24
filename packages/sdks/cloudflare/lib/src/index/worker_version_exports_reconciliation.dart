// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_version_exports_reconciliation_info.dart';
import 'worker_version_exports_reconciliation_renamed.dart';
import 'worker_version_exports_reconciliation_transfer_pending.dart';
import 'worker_version_exports_reconciliation_transferred.dart';
import 'worker_version_exports_reconciliation_warning.dart';

class const WorkerVersionExportsReconciliation({
  /// Class names for which a new namespace was provisioned.
  final pulumi.Input<List<String>?>? createds,

  /// Class names whose namespace was deleted by a `deleted` tombstone.
  final pulumi.Input<List<String>?>? deleteds,

  /// Non-blocking info entries (stale tombstones, tombstone applied with class still in code). See `exportsReconciliationInfo`.
  final pulumi.Input<List<WorkerVersionExportsReconciliationInfo>?>? infos,

  /// Source class names whose tombstone entry is now stale and safe to delete from `exports` (no remaining referencing scripts).
  final pulumi.Input<List<String>?>? removableEntries,

  /// Applied `renamed` tombstones.
  final pulumi.Input<List<WorkerVersionExportsReconciliationRenamed>?>?
  renameds,

  /// Phase-1 transfer hints recorded on the target side.
  final pulumi.Input<List<WorkerVersionExportsReconciliationTransferPending>?>?
  transferPendings,

  /// Committed `transferred` tombstones (phase-2).
  final pulumi.Input<List<WorkerVersionExportsReconciliationTransferred>?>?
  transferreds,

  /// Class names whose provisioned namespace was mutated in place.
  final pulumi.Input<List<String>?>? updateds,

  /// Non-blocking warnings. See `exportsReconciliationWarning`.
  final pulumi.Input<List<WorkerVersionExportsReconciliationWarning>?>?
  warnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createds': ?createds,
      'deleteds': ?deleteds,
      'infos':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerVersionExportsReconciliationInfo>,
            List<Map<String, dynamic>>
          >(
            infos,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerVersionExportsReconciliationInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'removableEntries': ?removableEntries,
      'renameds':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerVersionExportsReconciliationRenamed>,
            List<Map<String, dynamic>>
          >(
            renameds,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerVersionExportsReconciliationRenamed,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transferPendings':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerVersionExportsReconciliationTransferPending>,
            List<Map<String, dynamic>>
          >(
            transferPendings,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerVersionExportsReconciliationTransferPending,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transferreds':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerVersionExportsReconciliationTransferred>,
            List<Map<String, dynamic>>
          >(
            transferreds,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerVersionExportsReconciliationTransferred,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateds': ?updateds,
      'warnings':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerVersionExportsReconciliationWarning>,
            List<Map<String, dynamic>>
          >(
            warnings,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerVersionExportsReconciliationWarning,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createds: pulumi.decodeOptionalInput(
        map['createds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deleteds: pulumi.decodeOptionalInput(
        map['deleteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      infos: pulumi.decodeOptionalInput(
        map['infos'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerVersionExportsReconciliationInfo.fromMap,
        ),
      ),
      removableEntries: pulumi.decodeOptionalInput(
        map['removableEntries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      renameds: pulumi.decodeOptionalInput(
        map['renameds'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerVersionExportsReconciliationRenamed.fromMap,
        ),
      ),
      transferPendings: pulumi.decodeOptionalInput(
        map['transferPendings'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerVersionExportsReconciliationTransferPending.fromMap,
        ),
      ),
      transferreds: pulumi.decodeOptionalInput(
        map['transferreds'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerVersionExportsReconciliationTransferred.fromMap,
        ),
      ),
      updateds: pulumi.decodeOptionalInput(
        map['updateds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      warnings: pulumi.decodeOptionalInput(
        map['warnings'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerVersionExportsReconciliationWarning.fromMap,
        ),
      ),
    );
  }
}
