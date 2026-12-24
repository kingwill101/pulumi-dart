// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_admin_settings.dart';
import 'instance_controlled_egress_config.dart';
import 'instance_custom_domain.dart';
import 'instance_deny_maintenance_period.dart';
import 'instance_encryption_config.dart';
import 'instance_maintenance_window.dart';
import 'instance_oauth_config.dart';
import 'instance_periodic_export_config.dart';
import 'instance_psc_config.dart';
import 'instance_user_metadata.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// Looker instance Admin settings.
  /// Structure is documented below.
  final pulumi.Input<InstanceAdminSettings?>? adminSettings,

  /// Network name in the consumer project in the format of: projects/{project}/global/networks/{network}
  /// Note that the consumer network may be in a different GCP project than the consumer
  /// project that is hosting the Looker Instance.
  final pulumi.Input<String?>? consumerNetwork,

  /// Controlled egress configuration.
  /// Structure is documented below.
  final pulumi.Input<InstanceControlledEgressConfig?>? controlledEgressConfig,

  /// Whether controlled egress is enabled on the Looker instance.
  final pulumi.Input<bool?>? controlledEgressEnabled,

  /// The time the instance was created in RFC3339 UTC "Zulu" format,
  /// accurate to nanoseconds.
  final pulumi.Input<String?>? createTime,

  /// Custom domain settings for a Looker instance.
  /// Structure is documented below.
  final pulumi.Input<InstanceCustomDomain?>? customDomain,

  /// Policy to determine if the cluster should be deleted forcefully.
  /// If setting deletionPolicy = "FORCE", the Looker instance will be deleted regardless
  /// of its nested resources. If set to "DEFAULT", Looker instances that still have
  /// nested resources will return an error.
  ///
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", the command will behave as if set to "DEFAULT".
  ///
  /// Possible values: DEFAULT, FORCE, PREVENT, ABANDON, DELETE
  final pulumi.Input<String?>? deletionPolicy,

  /// Maintenance denial period for this instance.
  /// You must allow at least 14 days of maintenance availability
  /// between any two deny maintenance periods.
  /// Structure is documented below.
  final pulumi.Input<InstanceDenyMaintenancePeriod?>? denyMaintenancePeriod,

  /// Public Egress IP (IPv4).
  final pulumi.Input<String?>? egressPublicIp,

  /// Looker instance encryption settings.
  /// Structure is documented below.
  final pulumi.Input<InstanceEncryptionConfig?>? encryptionConfig,

  /// FIPS 140-2 Encryption enablement for Looker (Google Cloud Core).
  final pulumi.Input<bool?>? fipsEnabled,

  /// Gemini enablement for Looker (Google Cloud Core).
  final pulumi.Input<bool?>? geminiEnabled,

  /// Private Ingress IP (IPv4).
  final pulumi.Input<String?>? ingressPrivateIp,

  /// Public Ingress IP (IPv4).
  final pulumi.Input<String?>? ingressPublicIp,

  /// Looker instance URI which can be used to access the Looker Instance UI.
  final pulumi.Input<String?>? lookerUri,

  /// The Looker version that the instance is using.
  final pulumi.Input<String?>? lookerVersion,

  /// Maintenance window for an instance.
  /// Maintenance of your instance takes place once a month, and will require
  /// your instance to be restarted during updates, which will temporarily
  /// disrupt service.
  /// Structure is documented below.
  final pulumi.Input<InstanceMaintenanceWindow?>? maintenanceWindow,

  /// The ID of the instance or a fully qualified identifier for the instance.
  final pulumi.Input<String?>? name,

  /// Looker Instance OAuth login settings.
  /// Structure is documented below.
  final pulumi.Input<InstanceOauthConfig?>? oauthConfig,

  /// Configuration for periodic export.
  /// Structure is documented below.
  final pulumi.Input<InstancePeriodicExportConfig?>? periodicExportConfig,

  /// Platform editions for a Looker instance. Each edition maps to a set of instance features, like its size. Must be one of these values:
  /// - LOOKER_CORE_TRIAL: trial instance (Currently Unavailable)
  /// - LOOKER_CORE_STANDARD: pay as you go standard instance (Currently Unavailable)
  /// - LOOKER_CORE_STANDARD_ANNUAL: subscription standard instance
  /// - LOOKER_CORE_ENTERPRISE_ANNUAL: subscription enterprise instance
  /// - LOOKER_CORE_EMBED_ANNUAL: subscription embed instance
  /// - LOOKER_CORE_NONPROD_STANDARD_ANNUAL: nonprod subscription standard instance
  /// - LOOKER_CORE_NONPROD_ENTERPRISE_ANNUAL: nonprod subscription enterprise instance
  /// - LOOKER_CORE_NONPROD_EMBED_ANNUAL: nonprod subscription embed instance
  /// - LOOKER_CORE_TRIAL_STANDARD: A standard trial edition of Looker (Google Cloud core) product.
  /// - LOOKER_CORE_TRIAL_ENTERPRISE: An enterprise trial edition of Looker (Google Cloud core) product.
  /// - LOOKER_CORE_TRIAL_EMBED: An embed trial edition of Looker (Google Cloud core) product.
  /// Default value is `LOOKER_CORE_TRIAL`.
  /// Possible values are: `LOOKER_CORE_TRIAL`, `LOOKER_CORE_STANDARD`, `LOOKER_CORE_STANDARD_ANNUAL`, `LOOKER_CORE_ENTERPRISE_ANNUAL`, `LOOKER_CORE_EMBED_ANNUAL`, `LOOKER_CORE_NONPROD_STANDARD_ANNUAL`, `LOOKER_CORE_NONPROD_ENTERPRISE_ANNUAL`, `LOOKER_CORE_NONPROD_EMBED_ANNUAL`, `LOOKER_CORE_TRIAL_STANDARD`, `LOOKER_CORE_TRIAL_ENTERPRISE`, `LOOKER_CORE_TRIAL_EMBED`.
  final pulumi.Input<String?>? platformEdition,

  /// Whether private IP is enabled on the Looker instance.
  final pulumi.Input<bool?>? privateIpEnabled,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Information for Private Service Connect (PSC) setup for a Looker instance.
  /// Structure is documented below.
  final pulumi.Input<InstancePscConfig?>? pscConfig,

  /// Whether Public Service Connect (PSC) is enabled on the Looker instance
  final pulumi.Input<bool?>? pscEnabled,

  /// Whether public IP is enabled on the Looker instance.
  final pulumi.Input<bool?>? publicIpEnabled,

  /// The name of the Looker region of the instance.
  final pulumi.Input<String?>? region,

  /// Name of a reserved IP address range within the consumer network, to be used for
  /// private service access connection. User may or may not specify this in a request.
  final pulumi.Input<String?>? reservedRange,

  /// The time the instance was updated in RFC3339 UTC "Zulu" format,
  /// accurate to nanoseconds.
  final pulumi.Input<String?>? updateTime,

  /// Metadata about users for a Looker instance.
  /// These settings are only available when platform edition LOOKER_CORE_STANDARD is set.
  /// There are ten Standard and two Developer users included in the cost of the product.
  /// You can allocate additional Standard, Viewer, and Developer users for this instance.
  /// It is an optional step and can be modified later.
  /// With the Standard edition of Looker (Google Cloud core), you can provision up to 50
  /// total users, distributed across Viewer, Standard, and Developer.
  /// Structure is documented below.
  final pulumi.Input<InstanceUserMetadata?>? userMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminSettings':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceAdminSettings,
            Map<String, dynamic>
          >(adminSettings, (value) => value.toMap()),
      'consumerNetwork': ?consumerNetwork,
      'controlledEgressConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceControlledEgressConfig,
            Map<String, dynamic>
          >(controlledEgressConfig, (value) => value.toMap()),
      'controlledEgressEnabled': ?controlledEgressEnabled,
      'createTime': ?createTime,
      'customDomain':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceCustomDomain,
            Map<String, dynamic>
          >(customDomain, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'denyMaintenancePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceDenyMaintenancePeriod,
            Map<String, dynamic>
          >(denyMaintenancePeriod, (value) => value.toMap()),
      'egressPublicIp': ?egressPublicIp,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'fipsEnabled': ?fipsEnabled,
      'geminiEnabled': ?geminiEnabled,
      'ingressPrivateIp': ?ingressPrivateIp,
      'ingressPublicIp': ?ingressPublicIp,
      'lookerUri': ?lookerUri,
      'lookerVersion': ?lookerVersion,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'name': ?name,
      'oauthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceOauthConfig,
            Map<String, dynamic>
          >(oauthConfig, (value) => value.toMap()),
      'periodicExportConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePeriodicExportConfig,
            Map<String, dynamic>
          >(periodicExportConfig, (value) => value.toMap()),
      'platformEdition': ?platformEdition,
      'privateIpEnabled': ?privateIpEnabled,
      'project': ?project,
      'pscConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePscConfig,
            Map<String, dynamic>
          >(pscConfig, (value) => value.toMap()),
      'pscEnabled': ?pscEnabled,
      'publicIpEnabled': ?publicIpEnabled,
      'region': ?region,
      'reservedRange': ?reservedRange,
      'updateTime': ?updateTime,
      'userMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceUserMetadata,
            Map<String, dynamic>
          >(userMetadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminSettings: pulumi.decodeOptionalObjectInput(
        map['adminSettings'],
        InstanceAdminSettings.fromMap,
      ),
      consumerNetwork: pulumi.decodeOptionalInput(
        map['consumerNetwork'],
        pulumi.decodeString,
      ),
      controlledEgressConfig: pulumi.decodeOptionalObjectInput(
        map['controlledEgressConfig'],
        InstanceControlledEgressConfig.fromMap,
      ),
      controlledEgressEnabled: pulumi.decodeOptionalInput(
        map['controlledEgressEnabled'],
        pulumi.decodeBool,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      customDomain: pulumi.decodeOptionalObjectInput(
        map['customDomain'],
        InstanceCustomDomain.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      denyMaintenancePeriod: pulumi.decodeOptionalObjectInput(
        map['denyMaintenancePeriod'],
        InstanceDenyMaintenancePeriod.fromMap,
      ),
      egressPublicIp: pulumi.decodeOptionalInput(
        map['egressPublicIp'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        InstanceEncryptionConfig.fromMap,
      ),
      fipsEnabled: pulumi.decodeOptionalInput(
        map['fipsEnabled'],
        pulumi.decodeBool,
      ),
      geminiEnabled: pulumi.decodeOptionalInput(
        map['geminiEnabled'],
        pulumi.decodeBool,
      ),
      ingressPrivateIp: pulumi.decodeOptionalInput(
        map['ingressPrivateIp'],
        pulumi.decodeString,
      ),
      ingressPublicIp: pulumi.decodeOptionalInput(
        map['ingressPublicIp'],
        pulumi.decodeString,
      ),
      lookerUri: pulumi.decodeOptionalInput(
        map['lookerUri'],
        pulumi.decodeString,
      ),
      lookerVersion: pulumi.decodeOptionalInput(
        map['lookerVersion'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        InstanceMaintenanceWindow.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oauthConfig: pulumi.decodeOptionalObjectInput(
        map['oauthConfig'],
        InstanceOauthConfig.fromMap,
      ),
      periodicExportConfig: pulumi.decodeOptionalObjectInput(
        map['periodicExportConfig'],
        InstancePeriodicExportConfig.fromMap,
      ),
      platformEdition: pulumi.decodeOptionalInput(
        map['platformEdition'],
        pulumi.decodeString,
      ),
      privateIpEnabled: pulumi.decodeOptionalInput(
        map['privateIpEnabled'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pscConfig: pulumi.decodeOptionalObjectInput(
        map['pscConfig'],
        InstancePscConfig.fromMap,
      ),
      pscEnabled: pulumi.decodeOptionalInput(
        map['pscEnabled'],
        pulumi.decodeBool,
      ),
      publicIpEnabled: pulumi.decodeOptionalInput(
        map['publicIpEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservedRange: pulumi.decodeOptionalInput(
        map['reservedRange'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      userMetadata: pulumi.decodeOptionalObjectInput(
        map['userMetadata'],
        InstanceUserMetadata.fromMap,
      ),
    );
  }
}
