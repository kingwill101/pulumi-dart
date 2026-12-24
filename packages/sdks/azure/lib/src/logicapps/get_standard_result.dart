// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_standard_connection_string.dart';
import 'get_standard_identity.dart';
import 'get_standard_site_config.dart';
import 'get_standard_site_credential.dart';

/// Result data returned by getStandard.
class const GetStandardResult({
  /// The ID of the App Service Plan.
  final String? appServicePlanId,

  /// A map of key-value pairs for [App Settings](https://docs.microsoft.com/azure/azure-functions/functions-app-settings) and custom values.
  final Map<String, String>? appSettings,

  /// Controls the allowed range for bundle versions.
  final String? bundleVersion,

  /// Should the Logic App send session affinity cookies, which route client requests in the same session to the same instance.
  final bool? clientAffinityEnabled,

  /// The mode of the Logic App's client certificates requirement for incoming requests.
  final String? clientCertificateMode,

  /// A `connectionString` block as defined below.
  final List<GetStandardConnectionString>? connectionStrings,

  /// The custom domain verification of the Logic App.
  final String? customDomainVerificationId,

  /// The default hostname of the Logic App.
  final String? defaultHostname,

  /// Whether the Logic App is enabled.
  final bool? enabled,

  /// Whether the default FTP basic authentication publishing profile is enabled.
  final bool? ftpPublishBasicAuthenticationEnabled,

  /// Whether the Logic App can only be accessed via HTTPS.
  final bool? httpsOnly,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetStandardIdentity>? identities,

  /// The kind of the Logic App.
  final String? kind,

  /// The Azure location where the Logic App Standard exists.
  final String? location,

  /// The name for this IP Restriction.
  final String? name,

  /// The outbound IP addresses of the Logic App.
  final String? outboundIpAddresses,

  /// The possible outbound IP addresses of the Logic App.
  final String? possibleOutboundIpAddresses,

  /// Whether Public Network Access should be enabled or not.
  final String? publicNetworkAccess,
  final String? resourceGroupName,

  /// Whether the default SCM basic authentication publishing profile is enabled.
  final bool? scmPublishBasicAuthenticationEnabled,

  /// A `siteConfig` object as defined below.
  final GetStandardSiteConfig? siteConfig,

  /// A `siteCredential` block as defined below, which contains the site-level credentials used to publish to this Logic App.
  final List<GetStandardSiteCredential>? siteCredentials,

  /// The access key which will be used to access the backend storage account for the Logic App.
  final String? storageAccountAccessKey,

  /// The backend storage account name which will be used by this Logic App (e.g. for Stateful workflows data).
  final String? storageAccountName,

  /// The name of the share used by the logic app.
  final String? storageAccountShareName,

  /// The Key Vault Secret ID, optionally including version, that contains the connection string to the backend storage account for the Logic App.
  final String? storageKeyVaultSecretId,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// Whether the logic app should use the bundled extension package.
  final bool? useExtensionBundle,

  /// The runtime version associated with the Logic App.
  final String? version,

  /// The Virtual Network Subnet ID used for this IP Restriction.
  final String? virtualNetworkSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServicePlanId': ?appServicePlanId,
      'appSettings': ?appSettings,
      'bundleVersion': ?bundleVersion,
      'clientAffinityEnabled': ?clientAffinityEnabled,
      'clientCertificateMode': ?clientCertificateMode,
      'connectionStrings': ?switch (connectionStrings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStandardConnectionString,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customDomainVerificationId': ?customDomainVerificationId,
      'defaultHostname': ?defaultHostname,
      'enabled': ?enabled,
      'ftpPublishBasicAuthenticationEnabled':
          ?ftpPublishBasicAuthenticationEnabled,
      'httpsOnly': ?httpsOnly,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetStandardIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'outboundIpAddresses': ?outboundIpAddresses,
      'possibleOutboundIpAddresses': ?possibleOutboundIpAddresses,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': ?resourceGroupName,
      'scmPublishBasicAuthenticationEnabled':
          ?scmPublishBasicAuthenticationEnabled,
      'siteConfig': ?siteConfig?.toMap(),
      'siteCredentials': ?switch (siteCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStandardSiteCredential,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageAccountName': ?storageAccountName,
      'storageAccountShareName': ?storageAccountShareName,
      'storageKeyVaultSecretId': ?storageKeyVaultSecretId,
      'tags': ?tags,
      'useExtensionBundle': ?useExtensionBundle,
      'version': ?version,
      'virtualNetworkSubnetId': ?virtualNetworkSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServicePlanId: pulumi.decodeOptional(
        map['appServicePlanId'],
        pulumi.decodeString,
      ),
      appSettings: pulumi.decodeOptional(
        map['appSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      bundleVersion: pulumi.decodeOptional(
        map['bundleVersion'],
        pulumi.decodeString,
      ),
      clientAffinityEnabled: pulumi.decodeOptional(
        map['clientAffinityEnabled'],
        pulumi.decodeBool,
      ),
      clientCertificateMode: pulumi.decodeOptional(
        map['clientCertificateMode'],
        pulumi.decodeString,
      ),
      connectionStrings: pulumi.decodeOptional(
        map['connectionStrings'],
        (value) =>
            pulumi.decodeObjectList(value, GetStandardConnectionString.fromMap),
      ),
      customDomainVerificationId: pulumi.decodeOptional(
        map['customDomainVerificationId'],
        pulumi.decodeString,
      ),
      defaultHostname: pulumi.decodeOptional(
        map['defaultHostname'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      ftpPublishBasicAuthenticationEnabled: pulumi.decodeOptional(
        map['ftpPublishBasicAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      httpsOnly: pulumi.decodeOptional(map['httpsOnly'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetStandardIdentity.fromMap),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundIpAddresses: pulumi.decodeOptional(
        map['outboundIpAddresses'],
        pulumi.decodeString,
      ),
      possibleOutboundIpAddresses: pulumi.decodeOptional(
        map['possibleOutboundIpAddresses'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scmPublishBasicAuthenticationEnabled: pulumi.decodeOptional(
        map['scmPublishBasicAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      siteConfig: pulumi.decodeNullableObject(
        map['siteConfig'],
        GetStandardSiteConfig.fromMap,
      ),
      siteCredentials: pulumi.decodeOptional(
        map['siteCredentials'],
        (value) =>
            pulumi.decodeObjectList(value, GetStandardSiteCredential.fromMap),
      ),
      storageAccountAccessKey: pulumi.decodeOptional(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptional(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageAccountShareName: pulumi.decodeOptional(
        map['storageAccountShareName'],
        pulumi.decodeString,
      ),
      storageKeyVaultSecretId: pulumi.decodeOptional(
        map['storageKeyVaultSecretId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      useExtensionBundle: pulumi.decodeOptional(
        map['useExtensionBundle'],
        pulumi.decodeBool,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      virtualNetworkSubnetId: pulumi.decodeOptional(
        map['virtualNetworkSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
