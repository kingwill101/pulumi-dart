// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_deployment_properties_backup_schedule.dart';
import 'goldengate_deployment_properties_deployment_diagnostic_data.dart';
import 'goldengate_deployment_properties_ingress_ip.dart';
import 'goldengate_deployment_properties_lock.dart';
import 'goldengate_deployment_properties_maintenance_config.dart';
import 'goldengate_deployment_properties_maintenance_window.dart';
import 'goldengate_deployment_properties_ogg_data.dart';
import 'goldengate_deployment_properties_placement.dart';

class const GoldengateDeploymentProperties({
  /// The backup schedule of the GoldengateDeployment.
  /// Structure is documented below.
  final pulumi.Input<GoldengateDeploymentPropertiesBackupSchedule?>?
  backupSchedule,

  /// (Output)
  /// The category of the GoldengateDeployment.
  /// Possible values:
  /// DATA_REPLICATION
  /// DATA_TRANSFORMS
  final pulumi.Input<String?>? category,

  /// The Minimum number of OCPUs to be made available for this Deployment.
  final pulumi.Input<int?>? cpuCoreCount,

  /// (Output)
  /// The deployment backup id of the GoldengateDeployment.
  final pulumi.Input<String?>? deploymentBackupId,

  /// The deployment diagnostic data.
  /// Structure is documented below.
  final pulumi.Input<GoldengateDeploymentPropertiesDeploymentDiagnosticData?>?
  deploymentDiagnosticData,

  /// (Output)
  /// The deployment role of the GoldengateDeployment.
  /// Possible values:
  /// PRIMARY
  /// STANDBY
  final pulumi.Input<String?>? deploymentRole,

  /// A valid Goldengate Deployment type. For a list of supported types, use
  /// the `ListGoldengateDeploymentTypes` operation.
  required final pulumi.Input<String> deploymentType,

  /// (Output)
  /// The deployment url of the GoldengateDeployment.
  final pulumi.Input<String?>? deploymentUrl,

  /// The description of the GoldengateDeployment.
  final pulumi.Input<String?>? description,

  /// The environment type of the GoldengateDeployment.
  final pulumi.Input<String?>? environmentType,

  /// (Output)
  /// The Fully Qualified Domain Name of the GoldengateDeployment.
  final pulumi.Input<String?>? fqdn,

  /// (Output)
  /// Whether the GoldengateDeployment is healthy.
  final pulumi.Input<bool?>? healthy,

  /// (Output)
  /// The ingress ips of the GoldengateDeployment.
  /// Structure is documented below.
  final pulumi.Input<List<GoldengateDeploymentPropertiesIngressIp>?>?
  ingressIps,

  /// Indicates if auto scaling is enabled for the Deployment's CPU core count.
  final pulumi.Input<bool?>? isAutoScalingEnabled,

  /// (Output)
  /// Whether the GoldengateDeployment is of the latest version.
  final pulumi.Input<bool?>? isLatestVersion,

  /// (Output)
  /// Whether the GoldengateDeployment is public.
  final pulumi.Input<bool?>? isPublic,

  /// (Output)
  /// Whether storage utilization limit is exceeded of the GoldengateDeployment.
  final pulumi.Input<bool?>? isStorageUtilizationLimitExceeded,

  /// (Output)
  /// The time last backup scheduled of the GoldengateDeployment.
  final pulumi.Input<String?>? lastBackupScheduleTime,

  /// The Oracle license model that applies to a Deployment.
  /// Possible values:
  /// LICENSE_INCLUDED
  /// BRING_YOUR_OWN_LICENSE
  final pulumi.Input<String?>? licenseModel,

  /// (Output)
  /// The lifecycle details of the GoldengateDeployment.
  final pulumi.Input<String?>? lifecycleDetails,

  /// (Output)
  /// State of the GoldengateDeployment.
  /// Possible values:
  /// CREATING
  /// UPDATING
  /// ACTIVE
  /// INACTIVE
  /// DELETING
  /// DELETED
  /// FAILED
  /// NEEDS_ATTENTION
  /// IN_PROGRESS
  /// CANCELLING
  /// CANCELLED
  /// SUCCEEDED
  /// WAITING
  final pulumi.Input<String?>? lifecycleState,

  /// (Output)
  /// The lifecycle sub-state of the GoldengateDeployment.
  /// Possible values:
  /// RECOVERING
  /// STARTING
  /// STOPPING
  /// MOVING
  /// UPGRADING
  /// RESTORING
  /// BACKING_UP
  /// ROLLING_BACK
  final pulumi.Input<String?>? lifecycleSubState,

  /// (Output)
  /// The load balancer id of the GoldengateDeployment.
  final pulumi.Input<String?>? loadBalancerId,

  /// (Output)
  /// The load balancer subnet id of the GoldengateDeployment.
  final pulumi.Input<String?>? loadBalancerSubnetId,

  /// (Output)
  /// The locks of the GoldengateDeployment.
  /// Structure is documented below.
  final pulumi.Input<List<GoldengateDeploymentPropertiesLock>?>? locks,

  /// The maintenance configuration of the GoldengateDeployment.
  /// Structure is documented below.
  final pulumi.Input<GoldengateDeploymentPropertiesMaintenanceConfig?>?
  maintenanceConfig,

  /// The maintenance window of the GoldengateDeployment.
  /// Structure is documented below.
  final pulumi.Input<GoldengateDeploymentPropertiesMaintenanceWindow?>?
  maintenanceWindow,

  /// (Output)
  /// The time next backup scheduled of the GoldengateDeployment.
  final pulumi.Input<String?>? nextBackupScheduleTime,

  /// (Output)
  /// The next maintenance action type of the GoldengateDeployment.
  /// Possible values:
  /// UPGRADE
  final pulumi.Input<String?>? nextMaintenanceActionType,

  /// (Output)
  /// The next maintenance description of the GoldengateDeployment.
  final pulumi.Input<String?>? nextMaintenanceDescription,

  /// (Output)
  /// The time of next maintenance of the GoldengateDeployment.
  final pulumi.Input<String?>? nextMaintenanceTime,

  /// (Output)
  /// The nsg ids of the GoldengateDeployment.
  final pulumi.Input<List<String>?>? nsgIds,

  /// (Output)
  /// OCID of the GoldengateDeployment.
  final pulumi.Input<String?>? ocid,

  /// The Ogg data of the GoldengateDeployment.
  /// Structure is documented below.
  required final pulumi.Input<GoldengateDeploymentPropertiesOggData> oggData,

  /// (Output)
  /// The time ogg version supported until of the GoldengateDeployment.
  final pulumi.Input<String?>? oggVersionSupportEndTime,

  /// (Output)
  /// The placements of the GoldengateDeployment.
  /// Structure is documented below.
  final pulumi.Input<List<GoldengateDeploymentPropertiesPlacement>?>?
  placements,

  /// (Output)
  /// The private ip address of the GoldengateDeployment.
  final pulumi.Input<String?>? privateIpAddress,

  /// (Output)
  /// The public ip address of the GoldengateDeployment.
  final pulumi.Input<String?>? publicIpAddress,

  /// (Output)
  /// The time when the role of the GoldengateDeployment was changed.
  final pulumi.Input<String?>? roleChangeTime,

  /// (Output)
  /// The storage utilization in bytes of the GoldengateDeployment.
  final pulumi.Input<String?>? storageUtilizationBytes,

  /// (Output)
  /// The time the GoldengateDeployment was updated.
  final pulumi.Input<String?>? updateTime,

  /// (Output)
  /// The time upgrade required of the GoldengateDeployment.
  final pulumi.Input<String?>? upgradeRequiredTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateDeploymentPropertiesBackupSchedule,
            Map<String, dynamic>
          >(backupSchedule, (value) => value.toMap()),
      'category': ?category,
      'cpuCoreCount': ?cpuCoreCount,
      'deploymentBackupId': ?deploymentBackupId,
      'deploymentDiagnosticData':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateDeploymentPropertiesDeploymentDiagnosticData,
            Map<String, dynamic>
          >(deploymentDiagnosticData, (value) => value.toMap()),
      'deploymentRole': ?deploymentRole,
      'deploymentType': deploymentType,
      'deploymentUrl': ?deploymentUrl,
      'description': ?description,
      'environmentType': ?environmentType,
      'fqdn': ?fqdn,
      'healthy': ?healthy,
      'ingressIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoldengateDeploymentPropertiesIngressIp>,
            List<Map<String, dynamic>>
          >(
            ingressIps,
            (value) =>
                pulumi.Input.encodeList<
                  GoldengateDeploymentPropertiesIngressIp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isAutoScalingEnabled': ?isAutoScalingEnabled,
      'isLatestVersion': ?isLatestVersion,
      'isPublic': ?isPublic,
      'isStorageUtilizationLimitExceeded': ?isStorageUtilizationLimitExceeded,
      'lastBackupScheduleTime': ?lastBackupScheduleTime,
      'licenseModel': ?licenseModel,
      'lifecycleDetails': ?lifecycleDetails,
      'lifecycleState': ?lifecycleState,
      'lifecycleSubState': ?lifecycleSubState,
      'loadBalancerId': ?loadBalancerId,
      'loadBalancerSubnetId': ?loadBalancerSubnetId,
      'locks':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoldengateDeploymentPropertiesLock>,
            List<Map<String, dynamic>>
          >(
            locks,
            (value) =>
                pulumi.Input.encodeList<
                  GoldengateDeploymentPropertiesLock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateDeploymentPropertiesMaintenanceConfig,
            Map<String, dynamic>
          >(maintenanceConfig, (value) => value.toMap()),
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            GoldengateDeploymentPropertiesMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'nextBackupScheduleTime': ?nextBackupScheduleTime,
      'nextMaintenanceActionType': ?nextMaintenanceActionType,
      'nextMaintenanceDescription': ?nextMaintenanceDescription,
      'nextMaintenanceTime': ?nextMaintenanceTime,
      'nsgIds': ?nsgIds,
      'ocid': ?ocid,
      'oggData':
          pulumi.Input.mapInputValue<
            GoldengateDeploymentPropertiesOggData,
            Map<String, dynamic>
          >(oggData, (value) => value.toMap()),
      'oggVersionSupportEndTime': ?oggVersionSupportEndTime,
      'placements':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoldengateDeploymentPropertiesPlacement>,
            List<Map<String, dynamic>>
          >(
            placements,
            (value) =>
                pulumi.Input.encodeList<
                  GoldengateDeploymentPropertiesPlacement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateIpAddress': ?privateIpAddress,
      'publicIpAddress': ?publicIpAddress,
      'roleChangeTime': ?roleChangeTime,
      'storageUtilizationBytes': ?storageUtilizationBytes,
      'updateTime': ?updateTime,
      'upgradeRequiredTime': ?upgradeRequiredTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupSchedule: pulumi.decodeOptionalObjectInput(
        map['backupSchedule'],
        GoldengateDeploymentPropertiesBackupSchedule.fromMap,
      ),
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeOptionalInput(
        map['cpuCoreCount'],
        pulumi.decodeInt,
      ),
      deploymentBackupId: pulumi.decodeOptionalInput(
        map['deploymentBackupId'],
        pulumi.decodeString,
      ),
      deploymentDiagnosticData: pulumi.decodeOptionalObjectInput(
        map['deploymentDiagnosticData'],
        GoldengateDeploymentPropertiesDeploymentDiagnosticData.fromMap,
      ),
      deploymentRole: pulumi.decodeOptionalInput(
        map['deploymentRole'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      deploymentUrl: pulumi.decodeOptionalInput(
        map['deploymentUrl'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentType: pulumi.decodeOptionalInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      healthy: pulumi.decodeOptionalInput(map['healthy'], pulumi.decodeBool),
      ingressIps: pulumi.decodeOptionalInput(
        map['ingressIps'],
        (value) => pulumi.decodeObjectList(
          value,
          GoldengateDeploymentPropertiesIngressIp.fromMap,
        ),
      ),
      isAutoScalingEnabled: pulumi.decodeOptionalInput(
        map['isAutoScalingEnabled'],
        pulumi.decodeBool,
      ),
      isLatestVersion: pulumi.decodeOptionalInput(
        map['isLatestVersion'],
        pulumi.decodeBool,
      ),
      isPublic: pulumi.decodeOptionalInput(map['isPublic'], pulumi.decodeBool),
      isStorageUtilizationLimitExceeded: pulumi.decodeOptionalInput(
        map['isStorageUtilizationLimitExceeded'],
        pulumi.decodeBool,
      ),
      lastBackupScheduleTime: pulumi.decodeOptionalInput(
        map['lastBackupScheduleTime'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      lifecycleDetails: pulumi.decodeOptionalInput(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeOptionalInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      lifecycleSubState: pulumi.decodeOptionalInput(
        map['lifecycleSubState'],
        pulumi.decodeString,
      ),
      loadBalancerId: pulumi.decodeOptionalInput(
        map['loadBalancerId'],
        pulumi.decodeString,
      ),
      loadBalancerSubnetId: pulumi.decodeOptionalInput(
        map['loadBalancerSubnetId'],
        pulumi.decodeString,
      ),
      locks: pulumi.decodeOptionalInput(
        map['locks'],
        (value) => pulumi.decodeObjectList(
          value,
          GoldengateDeploymentPropertiesLock.fromMap,
        ),
      ),
      maintenanceConfig: pulumi.decodeOptionalObjectInput(
        map['maintenanceConfig'],
        GoldengateDeploymentPropertiesMaintenanceConfig.fromMap,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        GoldengateDeploymentPropertiesMaintenanceWindow.fromMap,
      ),
      nextBackupScheduleTime: pulumi.decodeOptionalInput(
        map['nextBackupScheduleTime'],
        pulumi.decodeString,
      ),
      nextMaintenanceActionType: pulumi.decodeOptionalInput(
        map['nextMaintenanceActionType'],
        pulumi.decodeString,
      ),
      nextMaintenanceDescription: pulumi.decodeOptionalInput(
        map['nextMaintenanceDescription'],
        pulumi.decodeString,
      ),
      nextMaintenanceTime: pulumi.decodeOptionalInput(
        map['nextMaintenanceTime'],
        pulumi.decodeString,
      ),
      nsgIds: pulumi.decodeOptionalInput(
        map['nsgIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      oggData: pulumi.decodeObjectInput(
        map['oggData'],
        GoldengateDeploymentPropertiesOggData.fromMap,
      ),
      oggVersionSupportEndTime: pulumi.decodeOptionalInput(
        map['oggVersionSupportEndTime'],
        pulumi.decodeString,
      ),
      placements: pulumi.decodeOptionalInput(
        map['placements'],
        (value) => pulumi.decodeObjectList(
          value,
          GoldengateDeploymentPropertiesPlacement.fromMap,
        ),
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeOptionalInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      roleChangeTime: pulumi.decodeOptionalInput(
        map['roleChangeTime'],
        pulumi.decodeString,
      ),
      storageUtilizationBytes: pulumi.decodeOptionalInput(
        map['storageUtilizationBytes'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      upgradeRequiredTime: pulumi.decodeOptionalInput(
        map['upgradeRequiredTime'],
        pulumi.decodeString,
      ),
    );
  }
}
