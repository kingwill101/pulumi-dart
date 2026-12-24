// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'admin_settings_response.dart';
import 'custom_domain_response.dart';
import 'deny_maintenance_period_response.dart';
import 'encryption_config_response.dart';
import 'maintenance_schedule_response.dart';
import 'maintenance_window_response.dart';
import 'oauth_config_response.dart';
import 'user_metadata_response.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  /// Looker Instance Admin settings.
  final AdminSettingsResponse? adminSettings,

  /// Network name in the consumer project. Format: `projects/{project}/global/networks/{network}`. Note that the consumer network may be in a different GCP project than the consumer project that is hosting the Looker Instance.
  final String? consumerNetwork,

  /// The time when the Looker instance provisioning was first requested.
  final String? createTime,
  final CustomDomainResponse? customDomain,

  /// Maintenance denial period for this instance.
  final DenyMaintenancePeriodResponse? denyMaintenancePeriod,

  /// Public Egress IP (IPv4).
  final String? egressPublicIp,

  /// Encryption configuration (CMEK). Only set if CMEK has been enabled on the instance.
  final EncryptionConfigResponse? encryptionConfig,

  /// Private Ingress IP (IPv4).
  final String? ingressPrivateIp,

  /// Public Ingress IP (IPv4).
  final String? ingressPublicIp,

  /// Last computed maintenance denial period for this instance.
  final DenyMaintenancePeriodResponse? lastDenyMaintenancePeriod,

  /// Looker instance URI which can be used to access the Looker Instance UI.
  final String? lookerUri,

  /// The Looker version that the instance is using.
  final String? lookerVersion,

  /// Maintenance schedule for this instance.
  final MaintenanceScheduleResponse? maintenanceSchedule,

  /// Maintenance window for this instance.
  final MaintenanceWindowResponse? maintenanceWindow,

  /// Format: `projects/{project}/locations/{location}/instances/{instance}`.
  final String? name,

  /// Looker instance OAuth login settings.
  final OAuthConfigResponse? oauthConfig,

  /// Platform edition.
  final String? platformEdition,

  /// Whether private IP is enabled on the Looker instance.
  final bool? privateIpEnabled,

  /// Whether public IP is enabled on the Looker instance.
  final bool? publicIpEnabled,

  /// Name of a reserved IP address range within the Instance.consumer_network, to be used for private services access connection. May or may not be specified in a create request.
  final String? reservedRange,

  /// The state of the instance.
  final String? state,

  /// The time when the Looker instance was last updated.
  final String? updateTime,

  /// User metadata.
  final UserMetadataResponse? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminSettings': ?adminSettings?.toMap(),
      'consumerNetwork': ?consumerNetwork,
      'createTime': ?createTime,
      'customDomain': ?customDomain?.toMap(),
      'denyMaintenancePeriod': ?denyMaintenancePeriod?.toMap(),
      'egressPublicIp': ?egressPublicIp,
      'encryptionConfig': ?encryptionConfig?.toMap(),
      'ingressPrivateIp': ?ingressPrivateIp,
      'ingressPublicIp': ?ingressPublicIp,
      'lastDenyMaintenancePeriod': ?lastDenyMaintenancePeriod?.toMap(),
      'lookerUri': ?lookerUri,
      'lookerVersion': ?lookerVersion,
      'maintenanceSchedule': ?maintenanceSchedule?.toMap(),
      'maintenanceWindow': ?maintenanceWindow?.toMap(),
      'name': ?name,
      'oauthConfig': ?oauthConfig?.toMap(),
      'platformEdition': ?platformEdition,
      'privateIpEnabled': ?privateIpEnabled,
      'publicIpEnabled': ?publicIpEnabled,
      'reservedRange': ?reservedRange,
      'state': ?state,
      'updateTime': ?updateTime,
      'userMetadata': ?userMetadata?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminSettings: pulumi.decodeNullableObject(
        map['adminSettings'],
        AdminSettingsResponse.fromMap,
      ),
      consumerNetwork: pulumi.decodeOptional(
        map['consumerNetwork'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      customDomain: pulumi.decodeNullableObject(
        map['customDomain'],
        CustomDomainResponse.fromMap,
      ),
      denyMaintenancePeriod: pulumi.decodeNullableObject(
        map['denyMaintenancePeriod'],
        DenyMaintenancePeriodResponse.fromMap,
      ),
      egressPublicIp: pulumi.decodeOptional(
        map['egressPublicIp'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeNullableObject(
        map['encryptionConfig'],
        EncryptionConfigResponse.fromMap,
      ),
      ingressPrivateIp: pulumi.decodeOptional(
        map['ingressPrivateIp'],
        pulumi.decodeString,
      ),
      ingressPublicIp: pulumi.decodeOptional(
        map['ingressPublicIp'],
        pulumi.decodeString,
      ),
      lastDenyMaintenancePeriod: pulumi.decodeNullableObject(
        map['lastDenyMaintenancePeriod'],
        DenyMaintenancePeriodResponse.fromMap,
      ),
      lookerUri: pulumi.decodeOptional(map['lookerUri'], pulumi.decodeString),
      lookerVersion: pulumi.decodeOptional(
        map['lookerVersion'],
        pulumi.decodeString,
      ),
      maintenanceSchedule: pulumi.decodeNullableObject(
        map['maintenanceSchedule'],
        MaintenanceScheduleResponse.fromMap,
      ),
      maintenanceWindow: pulumi.decodeNullableObject(
        map['maintenanceWindow'],
        MaintenanceWindowResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      oauthConfig: pulumi.decodeNullableObject(
        map['oauthConfig'],
        OAuthConfigResponse.fromMap,
      ),
      platformEdition: pulumi.decodeOptional(
        map['platformEdition'],
        pulumi.decodeString,
      ),
      privateIpEnabled: pulumi.decodeOptional(
        map['privateIpEnabled'],
        pulumi.decodeBool,
      ),
      publicIpEnabled: pulumi.decodeOptional(
        map['publicIpEnabled'],
        pulumi.decodeBool,
      ),
      reservedRange: pulumi.decodeOptional(
        map['reservedRange'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      userMetadata: pulumi.decodeNullableObject(
        map['userMetadata'],
        UserMetadataResponse.fromMap,
      ),
    );
  }
}
