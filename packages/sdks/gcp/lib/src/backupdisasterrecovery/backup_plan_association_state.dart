// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_plan_association_rules_config_info.dart';

/// Input properties used for looking up and filtering BackupPlanAssociation resources.
class const BackupPlanAssociationState({
  /// (Beta)
  /// The resource name of the auto protection policy binding that manages this backup plan association, if any.
  final pulumi.Input<String?>? autoProtectionPolicyBinding,

  /// The BP with which resource needs to be created
  /// Note:
  /// - A Backup Plan configured for 'compute.googleapis.com/Instance', can only protect instance type resources.
  /// - A Backup Plan configured for 'compute.googleapis.com/Disk' can be used to protect both standard Disks and Regional Disks resources.
  /// - A Backup Plan configured for 'file.googleapis.com/Instance' can only protect Filestore instances.
  /// - A Backup Plan configured for 'sqladmin.googleapis.com/Instance' can only protect Cloud SQL instances.
  /// - A Backup Plan configured for 'netapp.googleapis.com/Volume' can only protect NetApp volumes.
  final pulumi.Input<String?>? backupPlan,

  /// The id of backupplan association
  final pulumi.Input<String?>? backupPlanAssociationId,

  /// The time when the instance was created
  final pulumi.Input<String?>? createTime,

  /// Resource name of data source which will be used as storage location for backups taken
  final pulumi.Input<String?>? dataSource,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The location for the backupplan association
  final pulumi.Input<String?>? location,

  /// The name of backup plan association resource created
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The resource for which BPA needs to be created
  final pulumi.Input<String?>? resource,

  /// The resource type of workload on which backupplan is applied.
  /// Examples include, "compute.googleapis.com/Instance", "compute.googleapis.com/Disk", "compute.googleapis.com/RegionDisk", "file.googleapis.com/Instance", and "netapp.googleapis.com/Volume"
  final pulumi.Input<String?>? resourceType,

  /// Message for rules config info
  /// Structure is documented below.
  final pulumi.Input<List<BackupPlanAssociationRulesConfigInfo>?>?
  rulesConfigInfos,

  /// The time when the instance was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoProtectionPolicyBinding': ?autoProtectionPolicyBinding,
      'backupPlan': ?backupPlan,
      'backupPlanAssociationId': ?backupPlanAssociationId,
      'createTime': ?createTime,
      'dataSource': ?dataSource,
      'deletionPolicy': ?deletionPolicy,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'resource': ?resource,
      'resourceType': ?resourceType,
      'rulesConfigInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackupPlanAssociationRulesConfigInfo>,
            List<Map<String, dynamic>>
          >(
            rulesConfigInfos,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPlanAssociationRulesConfigInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProtectionPolicyBinding: pulumi.decodeOptionalInput(
        map['autoProtectionPolicyBinding'],
        pulumi.decodeString,
      ),
      backupPlan: pulumi.decodeOptionalInput(
        map['backupPlan'],
        pulumi.decodeString,
      ),
      backupPlanAssociationId: pulumi.decodeOptionalInput(
        map['backupPlanAssociationId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      rulesConfigInfos: pulumi.decodeOptionalInput(
        map['rulesConfigInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPlanAssociationRulesConfigInfo.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
