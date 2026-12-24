// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_diagnostics_response.dart';
import 'domain_security_settings_response.dart';
import 'ldaps_settings_response.dart';
import 'migration_properties_response.dart';
import 'notification_settings_response.dart';
import 'replica_set_response.dart';
import 'resource_forest_settings_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDomainService.
class GetDomainServiceResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Configuration diagnostics data containing latest execution from client.
  final ConfigDiagnosticsResponse? configDiagnostics;

  /// Deployment Id
  final String? deploymentId;

  /// Domain Configuration Type
  final String? domainConfigurationType;

  /// The name of the Azure domain that the user would like to deploy Domain Services to.
  final String? domainName;

  /// DomainSecurity Settings
  final DomainSecuritySettingsResponse? domainSecuritySettings;

  /// Resource etag
  final String? etag;

  /// Enabled or Disabled flag to turn on Group-based filtered sync
  final String? filteredSync;

  /// Resource Id
  final String? id;

  /// Secure LDAP Settings
  final LdapsSettingsResponse? ldapsSettings;

  /// Resource location
  final String? location;

  /// Migration Properties
  final MigrationPropertiesResponse? migrationProperties;

  /// Resource name
  final String? name;

  /// Notification Settings
  final NotificationSettingsResponse? notificationSettings;

  /// the current deployment or provisioning state, which only appears in the response.
  final String? provisioningState;

  /// List of ReplicaSets
  final List<ReplicaSetResponse>? replicaSets;

  /// Resource Forest Settings
  final ResourceForestSettingsResponse? resourceForestSettings;

  /// Sku Type
  final String? sku;

  /// The unique sync application id of the Azure AD Domain Services deployment.
  final String? syncApplicationId;

  /// SyncOwner ReplicaSet Id
  final String? syncOwner;

  /// All or CloudOnly, All users in AAD are synced to AAD DS domain or only users actively syncing in the cloud
  final String? syncScope;

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData;

  /// Resource tags
  final Map<String, String>? tags;

  /// Azure Active Directory Tenant Id
  final String? tenantId;

  /// Resource type
  final String? type;

  /// Data Model Version
  final int? version;

  /// Creates a new [GetDomainServiceResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [configDiagnostics] Configuration diagnostics data containing latest execution from client.
  /// [deploymentId] Deployment Id
  /// [domainConfigurationType] Domain Configuration Type
  /// [domainName] The name of the Azure domain that the user would like to deploy Domain Services to.
  /// [domainSecuritySettings] DomainSecurity Settings
  /// [etag] Resource etag
  /// [filteredSync] Enabled or Disabled flag to turn on Group-based filtered sync
  /// [id] Resource Id
  /// [ldapsSettings] Secure LDAP Settings
  /// [location] Resource location
  /// [migrationProperties] Migration Properties
  /// [name] Resource name
  /// [notificationSettings] Notification Settings
  /// [provisioningState] the current deployment or provisioning state, which only appears in the response.
  /// [replicaSets] List of ReplicaSets
  /// [resourceForestSettings] Resource Forest Settings
  /// [sku] Sku Type
  /// [syncApplicationId] The unique sync application id of the Azure AD Domain Services deployment.
  /// [syncOwner] SyncOwner ReplicaSet Id
  /// [syncScope] All or CloudOnly, All users in AAD are synced to AAD DS domain or only users actively syncing in the cloud
  /// [systemData] The system meta data relating to this resource.
  /// [tags] Resource tags
  /// [tenantId] Azure Active Directory Tenant Id
  /// [type] Resource type
  /// [version] Data Model Version
  new({
    this.azureApiVersion,
    this.configDiagnostics,
    this.deploymentId,
    this.domainConfigurationType,
    this.domainName,
    this.domainSecuritySettings,
    this.etag,
    this.filteredSync,
    this.id,
    this.ldapsSettings,
    this.location,
    this.migrationProperties,
    this.name,
    this.notificationSettings,
    this.provisioningState,
    this.replicaSets,
    this.resourceForestSettings,
    this.sku,
    this.syncApplicationId,
    this.syncOwner,
    String? syncScope,
    this.systemData,
    this.tags,
    this.tenantId,
    this.type,
    this.version,
  }) : syncScope = syncScope ?? 'All';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configDiagnostics': ?configDiagnostics?.toMap(),
      'deploymentId': ?deploymentId,
      'domainConfigurationType': ?domainConfigurationType,
      'domainName': ?domainName,
      'domainSecuritySettings': ?domainSecuritySettings?.toMap(),
      'etag': ?etag,
      'filteredSync': ?filteredSync,
      'id': ?id,
      'ldapsSettings': ?ldapsSettings?.toMap(),
      'location': ?location,
      'migrationProperties': ?migrationProperties?.toMap(),
      'name': ?name,
      'notificationSettings': ?notificationSettings?.toMap(),
      'provisioningState': ?provisioningState,
      'replicaSets': ?switch (replicaSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ReplicaSetResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceForestSettings': ?resourceForestSettings?.toMap(),
      'sku': ?sku,
      'syncApplicationId': ?syncApplicationId,
      'syncOwner': ?syncOwner,
      'syncScope': ?syncScope,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tenantId': ?tenantId,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configDiagnostics: pulumi.decodeNullableObject(
        map['configDiagnostics'],
        ConfigDiagnosticsResponse.fromMap,
      ),
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      domainConfigurationType: pulumi.decodeOptional(
        map['domainConfigurationType'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      domainSecuritySettings: pulumi.decodeNullableObject(
        map['domainSecuritySettings'],
        DomainSecuritySettingsResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      filteredSync: pulumi.decodeOptional(
        map['filteredSync'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ldapsSettings: pulumi.decodeNullableObject(
        map['ldapsSettings'],
        LdapsSettingsResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      migrationProperties: pulumi.decodeNullableObject(
        map['migrationProperties'],
        MigrationPropertiesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationSettings: pulumi.decodeNullableObject(
        map['notificationSettings'],
        NotificationSettingsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      replicaSets: pulumi.decodeOptional(
        map['replicaSets'],
        (value) => pulumi.decodeObjectList(value, ReplicaSetResponse.fromMap),
      ),
      resourceForestSettings: pulumi.decodeNullableObject(
        map['resourceForestSettings'],
        ResourceForestSettingsResponse.fromMap,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      syncApplicationId: pulumi.decodeOptional(
        map['syncApplicationId'],
        pulumi.decodeString,
      ),
      syncOwner: pulumi.decodeOptional(map['syncOwner'], pulumi.decodeString),
      syncScope: pulumi.decodeOptional(map['syncScope'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
