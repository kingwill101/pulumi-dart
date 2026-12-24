// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'admin_settings.dart';
import 'custom_domain.dart';
import 'deny_maintenance_period.dart';
import 'encryption_config.dart';
import 'instance_platform_edition.dart';
import 'maintenance_schedule.dart';
import 'maintenance_window.dart';
import 'oauth_config.dart';
import 'user_metadata.dart';

/// {@template pulumi_looker_v1_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_looker_v1_instance_args_doc}
class const InstanceArgs({
  /// Looker Instance Admin settings.
  final pulumi.Input<AdminSettings?>? adminSettings,

  /// Network name in the consumer project. Format: `projects/{project}/global/networks/{network}`. Note that the consumer network may be in a different GCP project than the consumer project that is hosting the Looker Instance.
  final pulumi.Input<String?>? consumerNetwork,
  final pulumi.Input<CustomDomain?>? customDomain,

  /// Maintenance denial period for this instance.
  final pulumi.Input<DenyMaintenancePeriod?>? denyMaintenancePeriod,

  /// Encryption configuration (CMEK). Only set if CMEK has been enabled on the instance.
  final pulumi.Input<EncryptionConfig?>? encryptionConfig,

  /// Required. The unique instance identifier. Must contain only lowercase letters, numbers, or hyphens, with the first character a letter and the last a letter or a number. 63 characters maximum.
  required final pulumi.Input<String> instanceId,
  final pulumi.Input<String?>? location,

  /// Maintenance schedule for this instance.
  final pulumi.Input<MaintenanceSchedule?>? maintenanceSchedule,

  /// Maintenance window for this instance.
  final pulumi.Input<MaintenanceWindow?>? maintenanceWindow,

  /// Looker instance OAuth login settings.
  final pulumi.Input<OAuthConfig?>? oauthConfig,

  /// Platform edition.
  final pulumi.Input<InstancePlatformEdition?>? platformEdition,

  /// Whether private IP is enabled on the Looker instance.
  final pulumi.Input<bool?>? privateIpEnabled,
  final pulumi.Input<String?>? project,

  /// Whether public IP is enabled on the Looker instance.
  final pulumi.Input<bool?>? publicIpEnabled,

  /// Name of a reserved IP address range within the Instance.consumer_network, to be used for private services access connection. May or may not be specified in a create request.
  final pulumi.Input<String?>? reservedRange,

  /// User metadata.
  final pulumi.Input<UserMetadata?>? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AdminSettings,
            Map<String, dynamic>
          >(adminSettings, (value) => value.toMap()),
      'consumerNetwork': ?consumerNetwork,
      'customDomain':
          ?pulumi.Input.mapOptionalInputValue<
            CustomDomain,
            Map<String, dynamic>
          >(customDomain, (value) => value.toMap()),
      'denyMaintenancePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            DenyMaintenancePeriod,
            Map<String, dynamic>
          >(denyMaintenancePeriod, (value) => value.toMap()),
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'instanceId': instanceId,
      'location': ?location,
      'maintenanceSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceSchedule,
            Map<String, dynamic>
          >(maintenanceSchedule, (value) => value.toMap()),
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'oauthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            OAuthConfig,
            Map<String, dynamic>
          >(oauthConfig, (value) => value.toMap()),
      'platformEdition':
          ?pulumi.Input.mapOptionalInputValue<InstancePlatformEdition, String>(
            platformEdition,
            (value) => value.wireValue,
          ),
      'privateIpEnabled': ?privateIpEnabled,
      'project': ?project,
      'publicIpEnabled': ?publicIpEnabled,
      'reservedRange': ?reservedRange,
      'userMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            UserMetadata,
            Map<String, dynamic>
          >(userMetadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminSettings: pulumi.decodeOptionalObjectInput(
        map['adminSettings'],
        AdminSettings.fromMap,
      ),
      consumerNetwork: pulumi.decodeOptionalInput(
        map['consumerNetwork'],
        pulumi.decodeString,
      ),
      customDomain: pulumi.decodeOptionalObjectInput(
        map['customDomain'],
        CustomDomain.fromMap,
      ),
      denyMaintenancePeriod: pulumi.decodeOptionalObjectInput(
        map['denyMaintenancePeriod'],
        DenyMaintenancePeriod.fromMap,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        EncryptionConfig.fromMap,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceSchedule: pulumi.decodeOptionalObjectInput(
        map['maintenanceSchedule'],
        MaintenanceSchedule.fromMap,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        MaintenanceWindow.fromMap,
      ),
      oauthConfig: pulumi.decodeOptionalObjectInput(
        map['oauthConfig'],
        OAuthConfig.fromMap,
      ),
      platformEdition: pulumi.decodeEnumOptionalInput(
        map['platformEdition'],
        InstancePlatformEdition.fromValue,
      ),
      privateIpEnabled: pulumi.decodeOptionalInput(
        map['privateIpEnabled'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publicIpEnabled: pulumi.decodeOptionalInput(
        map['publicIpEnabled'],
        pulumi.decodeBool,
      ),
      reservedRange: pulumi.decodeOptionalInput(
        map['reservedRange'],
        pulumi.decodeString,
      ),
      userMetadata: pulumi.decodeOptionalObjectInput(
        map['userMetadata'],
        UserMetadata.fromMap,
      ),
    );
  }
}
