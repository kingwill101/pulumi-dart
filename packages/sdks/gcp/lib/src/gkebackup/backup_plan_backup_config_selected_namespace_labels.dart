// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_plan_backup_config_selected_namespace_labels_resource_label.dart';

class const BackupPlanBackupConfigSelectedNamespaceLabels({
  /// A list of Kubernetes Namespace labels.
  /// Structure is documented below.
  required final pulumi.Input<
    List<BackupPlanBackupConfigSelectedNamespaceLabelsResourceLabel>
  >
  resourceLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceLabels':
          pulumi.Input.mapInputValue<
            List<BackupPlanBackupConfigSelectedNamespaceLabelsResourceLabel>,
            List<Map<String, dynamic>>
          >(
            resourceLabels,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPlanBackupConfigSelectedNamespaceLabelsResourceLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceLabels: pulumi.decodeInput(
        map['resourceLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPlanBackupConfigSelectedNamespaceLabelsResourceLabel.fromMap,
        ),
      ),
    );
  }
}
