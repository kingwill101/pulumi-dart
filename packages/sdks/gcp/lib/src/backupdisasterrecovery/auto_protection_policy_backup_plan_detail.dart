// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoProtectionPolicyBackupPlanDetail({
  /// The resource name of the backup plan to apply to the matching resources, in the format
  /// `projects/{project}/locations/{location}/backupPlans/{backup_plan_id}`. The backup plan
  /// must be in the same location as the auto protection policy.
  required final pulumi.Input<String> backupPlan,

  /// The type of resource that this policy automatically protects, for example
  /// `compute.googleapis.com/Instance` or `compute.googleapis.com/Disk`.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPlan': backupPlan,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPlan: pulumi.decodeInput(map['backupPlan'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
