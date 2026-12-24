// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_plan_backup_config_selected_applications_namespaced_name.dart';

class const BackupPlanBackupConfigSelectedApplications({
  /// A list of namespaced Kubernetes resources.
  /// Structure is documented below.
  required final pulumi.Input<
    List<BackupPlanBackupConfigSelectedApplicationsNamespacedName>
  >
  namespacedNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespacedNames':
          pulumi.Input.mapInputValue<
            List<BackupPlanBackupConfigSelectedApplicationsNamespacedName>,
            List<Map<String, dynamic>>
          >(
            namespacedNames,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPlanBackupConfigSelectedApplicationsNamespacedName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespacedNames: pulumi.decodeInput(
        map['namespacedNames'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPlanBackupConfigSelectedApplicationsNamespacedName.fromMap,
        ),
      ),
    );
  }
}
