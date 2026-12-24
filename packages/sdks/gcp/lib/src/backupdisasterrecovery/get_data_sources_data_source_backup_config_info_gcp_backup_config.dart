// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSourcesDataSourceBackupConfigInfoGcpBackupConfig({
  /// The name of the backup plan.
  required final pulumi.Input<String> backupPlan,

  /// The name of the backup plan association.
  required final pulumi.Input<String> backupPlanAssociation,

  /// The description of the backup plan.
  required final pulumi.Input<String> backupPlanDescription,

  /// The names of the backup plan rules which point to this backupvault
  required final pulumi.Input<List<String>> backupPlanRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPlan': backupPlan,
      'backupPlanAssociation': backupPlanAssociation,
      'backupPlanDescription': backupPlanDescription,
      'backupPlanRules': backupPlanRules,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPlan: pulumi.decodeInput(map['backupPlan'], pulumi.decodeString),
      backupPlanAssociation: pulumi.decodeInput(
        map['backupPlanAssociation'],
        pulumi.decodeString,
      ),
      backupPlanDescription: pulumi.decodeInput(
        map['backupPlanDescription'],
        pulumi.decodeString,
      ),
      backupPlanRules: pulumi.decodeInput(
        map['backupPlanRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
