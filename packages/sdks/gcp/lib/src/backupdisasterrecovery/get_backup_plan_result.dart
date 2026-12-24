// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backup_plan_backup_rule.dart';
import 'get_backup_plan_compute_instance_backup_plan_property.dart';
import 'get_backup_plan_disk_backup_plan_property.dart';

/// Result data returned by getBackupPlan.
class const GetBackupPlanResult({
  final String? backupPlanId,
  final List<GetBackupPlanBackupRule>? backupRules,
  final String? backupVault,
  final String? backupVaultServiceAccount,
  final List<GetBackupPlanComputeInstanceBackupPlanProperty>?
  computeInstanceBackupPlanProperties,
  final String? createTime,
  final String? deletionPolicy,
  final String? description,
  final List<GetBackupPlanDiskBackupPlanProperty>? diskBackupPlanProperties,
  final Map<String, String>? effectiveLabels,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? location,
  final int? logRetentionDays,
  final int? maxCustomOnDemandRetentionDays,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? resourceType,
  final List<String>? supportedResourceTypes,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPlanId': ?backupPlanId,
      'backupRules': ?switch (backupRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackupPlanBackupRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backupVault': ?backupVault,
      'backupVaultServiceAccount': ?backupVaultServiceAccount,
      'computeInstanceBackupPlanProperties':
          ?switch (computeInstanceBackupPlanProperties) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetBackupPlanComputeInstanceBackupPlanProperty,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'diskBackupPlanProperties': ?switch (diskBackupPlanProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackupPlanDiskBackupPlanProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'effectiveLabels': ?effectiveLabels,
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'logRetentionDays': ?logRetentionDays,
      'maxCustomOnDemandRetentionDays': ?maxCustomOnDemandRetentionDays,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'resourceType': ?resourceType,
      'supportedResourceTypes': ?supportedResourceTypes,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPlanId: pulumi.decodeOptional(
        map['backupPlanId'],
        pulumi.decodeString,
      ),
      backupRules: pulumi.decodeOptional(
        map['backupRules'],
        (value) =>
            pulumi.decodeObjectList(value, GetBackupPlanBackupRule.fromMap),
      ),
      backupVault: pulumi.decodeOptional(
        map['backupVault'],
        pulumi.decodeString,
      ),
      backupVaultServiceAccount: pulumi.decodeOptional(
        map['backupVaultServiceAccount'],
        pulumi.decodeString,
      ),
      computeInstanceBackupPlanProperties: pulumi.decodeOptional(
        map['computeInstanceBackupPlanProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupPlanComputeInstanceBackupPlanProperty.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      diskBackupPlanProperties: pulumi.decodeOptional(
        map['diskBackupPlanProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupPlanDiskBackupPlanProperty.fromMap,
        ),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logRetentionDays: pulumi.decodeOptional(
        map['logRetentionDays'],
        pulumi.decodeInt,
      ),
      maxCustomOnDemandRetentionDays: pulumi.decodeOptional(
        map['maxCustomOnDemandRetentionDays'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceType: pulumi.decodeOptional(
        map['resourceType'],
        pulumi.decodeString,
      ),
      supportedResourceTypes: pulumi.decodeOptional(
        map['supportedResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
