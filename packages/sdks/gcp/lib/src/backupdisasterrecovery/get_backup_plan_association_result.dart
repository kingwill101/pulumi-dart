// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backup_plan_association_rules_config_info.dart';

/// Result data returned by getBackupPlanAssociation.
class const GetBackupPlanAssociationResult({
  final String? autoProtectionPolicyBinding,
  final String? backupPlan,
  final String? backupPlanAssociationId,
  final String? createTime,
  final String? dataSource,
  final String? deletionPolicy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? name,
  final String? project,
  final String? resource,
  final String? resourceType,
  final List<GetBackupPlanAssociationRulesConfigInfo>? rulesConfigInfos,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoProtectionPolicyBinding': ?autoProtectionPolicyBinding,
      'backupPlan': ?backupPlan,
      'backupPlanAssociationId': ?backupPlanAssociationId,
      'createTime': ?createTime,
      'dataSource': ?dataSource,
      'deletionPolicy': ?deletionPolicy,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'resource': ?resource,
      'resourceType': ?resourceType,
      'rulesConfigInfos': ?switch (rulesConfigInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackupPlanAssociationRulesConfigInfo,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProtectionPolicyBinding: pulumi.decodeOptional(
        map['autoProtectionPolicyBinding'],
        pulumi.decodeString,
      ),
      backupPlan: pulumi.decodeOptional(map['backupPlan'], pulumi.decodeString),
      backupPlanAssociationId: pulumi.decodeOptional(
        map['backupPlanAssociationId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataSource: pulumi.decodeOptional(map['dataSource'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      resource: pulumi.decodeOptional(map['resource'], pulumi.decodeString),
      resourceType: pulumi.decodeOptional(
        map['resourceType'],
        pulumi.decodeString,
      ),
      rulesConfigInfos: pulumi.decodeOptional(
        map['rulesConfigInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupPlanAssociationRulesConfigInfo.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
