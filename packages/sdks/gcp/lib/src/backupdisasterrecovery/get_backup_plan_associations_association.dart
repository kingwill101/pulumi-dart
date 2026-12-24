// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backup_plan_associations_association_rules_config_info.dart';

class const GetBackupPlanAssociationsAssociation({
  /// The backup plan to which the resource is attached.
  required final pulumi.Input<String> backupPlan,
  required final pulumi.Input<String> createTime,

  /// The resource name of data source which will be used as storage location for backups taken.
  required final pulumi.Input<String> dataSource,

  /// The full name of the backup plan association resource.
  required final pulumi.Input<String> name,

  /// The resource to which the backup plan is applied.
  required final pulumi.Input<String> resource,

  /// A list containing information about the backup rules. Each object in the list contains:
  required final pulumi.Input<
    List<GetBackupPlanAssociationsAssociationRulesConfigInfo>
  >
  rulesConfigInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPlan': backupPlan,
      'createTime': createTime,
      'dataSource': dataSource,
      'name': name,
      'resource': resource,
      'rulesConfigInfos':
          pulumi.Input.mapInputValue<
            List<GetBackupPlanAssociationsAssociationRulesConfigInfo>,
            List<Map<String, dynamic>>
          >(
            rulesConfigInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackupPlanAssociationsAssociationRulesConfigInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPlan: pulumi.decodeInput(map['backupPlan'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      dataSource: pulumi.decodeInput(map['dataSource'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
      rulesConfigInfos: pulumi.decodeInput(
        map['rulesConfigInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupPlanAssociationsAssociationRulesConfigInfo.fromMap,
        ),
      ),
    );
  }
}
