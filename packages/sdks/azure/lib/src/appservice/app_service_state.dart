// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_service_auth_settings.dart';
import 'app_service_backup.dart';
import 'app_service_connection_string.dart';
import 'app_service_identity.dart';
import 'app_service_logs.dart';
import 'app_service_site_config.dart';
import 'app_service_site_credential.dart';
import 'app_service_source_control.dart';
import 'app_service_storage_account.dart';

/// Input properties used for looking up and filtering AppService resources.
class const AppServiceState({
  /// The ID of the App Service Plan within which to create this App Service.
  final pulumi.Input<String?>? appServicePlanId,

  /// A key-value pair of App Settings.
  final pulumi.Input<Map<String, String>?>? appSettings,

  /// A `authSettings` block as defined below.
  final pulumi.Input<AppServiceAuthSettings?>? authSettings,

  /// A `backup` block as defined below.
  final pulumi.Input<AppServiceBackup?>? backup,

  /// Should the App Service send session affinity cookies, which route client requests in the same session to the same instance?
  final pulumi.Input<bool?>? clientAffinityEnabled,

  /// Does the App Service require client certificates for incoming requests? Defaults to `false`.
  final pulumi.Input<bool?>? clientCertEnabled,

  /// Mode of client certificates for this App Service. Possible values are `Required`, `Optional` and `OptionalInteractiveUser`. If this parameter is set, `clientCertEnabled` must be set to `true`, otherwise this parameter is ignored.
  final pulumi.Input<String?>? clientCertMode,

  /// One or more `connectionString` blocks as defined below.
  final pulumi.Input<List<AppServiceConnectionString>?>? connectionStrings,

  /// An identifier used by App Service to perform domain ownership verification via DNS TXT record.
  final pulumi.Input<String?>? customDomainVerificationId,

  /// The Default Hostname associated with the App Service - such as `mysite.azurewebsites.net`
  final pulumi.Input<String?>? defaultSiteHostname,

  /// Is the App Service Enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Can the App Service only be accessed via HTTPS? Defaults to `false`.
  final pulumi.Input<bool?>? httpsOnly,

  /// An `identity` block as defined below.
  final pulumi.Input<AppServiceIdentity?>? identity,

  /// The User Assigned Identity Id used for looking up KeyVault secrets. The identity must be assigned to the application. [For more information see - Access vaults with a user-assigned identity](https://docs.microsoft.com/azure/app-service/app-service-key-vault-references#access-vaults-with-a-user-assigned-identity)
  final pulumi.Input<String?>? keyVaultReferenceIdentityId,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `logs` block as defined below.
  final pulumi.Input<AppServiceLogs?>? logs,

  /// Specifies the name of the App Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of outbound IP addresses - such as `["52.23.25.3", "52.143.43.12"]`
  final pulumi.Input<List<String>?>? outboundIpAddressLists,

  /// A comma separated list of outbound IP addresses - such as `52.23.25.3,52.143.43.12`
  final pulumi.Input<String?>? outboundIpAddresses,

  /// A list of outbound IP addresses - such as `["52.23.25.3", "52.143.43.12", "52.143.43.17"]` - not all of which are necessarily in use. Superset of `outboundIpAddressList`.
  final pulumi.Input<List<String>?>? possibleOutboundIpAddressLists,

  /// A comma separated list of outbound IP addresses - such as `52.23.25.3,52.143.43.12,52.143.43.17` - not all of which are necessarily in use. Superset of `outboundIpAddresses`.
  final pulumi.Input<String?>? possibleOutboundIpAddresses,

  /// The name of the resource group in which to create the App Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `siteConfig` block as defined below.
  final pulumi.Input<AppServiceSiteConfig?>? siteConfig,

  /// A `siteCredential` block as defined below, which contains the site-level credentials used to publish to this App Service.
  final pulumi.Input<List<AppServiceSiteCredential>?>? siteCredentials,

  /// A `sourceControl` block as defined below.
  final pulumi.Input<AppServiceSourceControl?>? sourceControl,

  /// One or more `storageAccount` blocks as defined below.
  final pulumi.Input<List<AppServiceStorageAccount>?>? storageAccounts,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServicePlanId': ?appServicePlanId,
      'appSettings': ?appSettings,
      'authSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceAuthSettings,
            Map<String, dynamic>
          >(authSettings, (value) => value.toMap()),
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceBackup,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'clientAffinityEnabled': ?clientAffinityEnabled,
      'clientCertEnabled': ?clientCertEnabled,
      'clientCertMode': ?clientCertMode,
      'connectionStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppServiceConnectionString>,
            List<Map<String, dynamic>>
          >(
            connectionStrings,
            (value) =>
                pulumi.Input.encodeList<
                  AppServiceConnectionString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customDomainVerificationId': ?customDomainVerificationId,
      'defaultSiteHostname': ?defaultSiteHostname,
      'enabled': ?enabled,
      'httpsOnly': ?httpsOnly,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyVaultReferenceIdentityId': ?keyVaultReferenceIdentityId,
      'location': ?location,
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'name': ?name,
      'outboundIpAddressLists': ?outboundIpAddressLists,
      'outboundIpAddresses': ?outboundIpAddresses,
      'possibleOutboundIpAddressLists': ?possibleOutboundIpAddressLists,
      'possibleOutboundIpAddresses': ?possibleOutboundIpAddresses,
      'resourceGroupName': ?resourceGroupName,
      'siteConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceSiteConfig,
            Map<String, dynamic>
          >(siteConfig, (value) => value.toMap()),
      'siteCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppServiceSiteCredential>,
            List<Map<String, dynamic>>
          >(
            siteCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  AppServiceSiteCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceControl':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceSourceControl,
            Map<String, dynamic>
          >(sourceControl, (value) => value.toMap()),
      'storageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppServiceStorageAccount>,
            List<Map<String, dynamic>>
          >(
            storageAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  AppServiceStorageAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServicePlanId: pulumi.decodeOptionalInput(
        map['appServicePlanId'],
        pulumi.decodeString,
      ),
      appSettings: pulumi.decodeOptionalInput(
        map['appSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authSettings: pulumi.decodeOptionalObjectInput(
        map['authSettings'],
        AppServiceAuthSettings.fromMap,
      ),
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        AppServiceBackup.fromMap,
      ),
      clientAffinityEnabled: pulumi.decodeOptionalInput(
        map['clientAffinityEnabled'],
        pulumi.decodeBool,
      ),
      clientCertEnabled: pulumi.decodeOptionalInput(
        map['clientCertEnabled'],
        pulumi.decodeBool,
      ),
      clientCertMode: pulumi.decodeOptionalInput(
        map['clientCertMode'],
        pulumi.decodeString,
      ),
      connectionStrings: pulumi.decodeOptionalInput(
        map['connectionStrings'],
        (value) =>
            pulumi.decodeObjectList(value, AppServiceConnectionString.fromMap),
      ),
      customDomainVerificationId: pulumi.decodeOptionalInput(
        map['customDomainVerificationId'],
        pulumi.decodeString,
      ),
      defaultSiteHostname: pulumi.decodeOptionalInput(
        map['defaultSiteHostname'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AppServiceIdentity.fromMap,
      ),
      keyVaultReferenceIdentityId: pulumi.decodeOptionalInput(
        map['keyVaultReferenceIdentityId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logs: pulumi.decodeOptionalObjectInput(
        map['logs'],
        AppServiceLogs.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outboundIpAddressLists: pulumi.decodeOptionalInput(
        map['outboundIpAddressLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outboundIpAddresses: pulumi.decodeOptionalInput(
        map['outboundIpAddresses'],
        pulumi.decodeString,
      ),
      possibleOutboundIpAddressLists: pulumi.decodeOptionalInput(
        map['possibleOutboundIpAddressLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      possibleOutboundIpAddresses: pulumi.decodeOptionalInput(
        map['possibleOutboundIpAddresses'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteConfig: pulumi.decodeOptionalObjectInput(
        map['siteConfig'],
        AppServiceSiteConfig.fromMap,
      ),
      siteCredentials: pulumi.decodeOptionalInput(
        map['siteCredentials'],
        (value) =>
            pulumi.decodeObjectList(value, AppServiceSiteCredential.fromMap),
      ),
      sourceControl: pulumi.decodeOptionalObjectInput(
        map['sourceControl'],
        AppServiceSourceControl.fromMap,
      ),
      storageAccounts: pulumi.decodeOptionalInput(
        map['storageAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, AppServiceStorageAccount.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
