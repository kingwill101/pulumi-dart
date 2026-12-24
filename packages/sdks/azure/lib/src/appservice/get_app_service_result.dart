// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_service_connection_string.dart';
import 'get_app_service_site_config.dart';
import 'get_app_service_site_credential.dart';
import 'get_app_service_source_control.dart';

/// Result data returned by getAppService.
class const GetAppServiceResult({
  /// The ID of the App Service Plan within which the App Service exists.
  final String? appServicePlanId,

  /// A key-value pair of App Settings for the App Service.
  final Map<String, String>? appSettings,

  /// Does the App Service send session affinity cookies, which route client requests in the same session to the same instance?
  final bool? clientAffinityEnabled,

  /// Does the App Service require client certificates for incoming requests?
  final bool? clientCertEnabled,

  /// An `connectionString` block as defined below.
  final List<GetAppServiceConnectionString>? connectionStrings,

  /// An identifier used by App Service to perform domain ownership verification via DNS TXT record.
  final String? customDomainVerificationId,

  /// The Default Hostname associated with the App Service - such as `mysite.azurewebsites.net`
  final String? defaultSiteHostname,

  /// Is the App Service Enabled?
  final bool? enabled,

  /// Can the App Service only be accessed via HTTPS?
  final bool? httpsOnly,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure location where the App Service exists.
  final String? location,

  /// The name for this IP Restriction.
  final String? name,

  /// A list of outbound IP addresses - such as `["52.23.25.3", "52.143.43.12"]`
  final List<String>? outboundIpAddressLists,

  /// A comma separated list of outbound IP addresses - such as `52.23.25.3,52.143.43.12`
  final String? outboundIpAddresses,

  /// A list of outbound IP addresses - such as `["52.23.25.3", "52.143.43.12", "52.143.43.17"]` - not all of which are necessarily in use. Superset of `outboundIpAddressList`.
  final List<String>? possibleOutboundIpAddressLists,

  /// A comma separated list of outbound IP addresses - such as `52.23.25.3,52.143.43.12,52.143.43.17` - not all of which are necessarily in use. Superset of `outboundIpAddresses`.
  final String? possibleOutboundIpAddresses,
  final String? resourceGroupName,

  /// A `siteConfig` block as defined below.
  final List<GetAppServiceSiteConfig>? siteConfigs,
  final List<GetAppServiceSiteCredential>? siteCredentials,

  /// A `sourceControl` block as defined below.
  final List<GetAppServiceSourceControl>? sourceControls,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServicePlanId': ?appServicePlanId,
      'appSettings': ?appSettings,
      'clientAffinityEnabled': ?clientAffinityEnabled,
      'clientCertEnabled': ?clientCertEnabled,
      'connectionStrings': ?switch (connectionStrings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAppServiceConnectionString,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customDomainVerificationId': ?customDomainVerificationId,
      'defaultSiteHostname': ?defaultSiteHostname,
      'enabled': ?enabled,
      'httpsOnly': ?httpsOnly,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'outboundIpAddressLists': ?outboundIpAddressLists,
      'outboundIpAddresses': ?outboundIpAddresses,
      'possibleOutboundIpAddressLists': ?possibleOutboundIpAddressLists,
      'possibleOutboundIpAddresses': ?possibleOutboundIpAddresses,
      'resourceGroupName': ?resourceGroupName,
      'siteConfigs': ?switch (siteConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAppServiceSiteConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'siteCredentials': ?switch (siteCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAppServiceSiteCredential,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceControls': ?switch (sourceControls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAppServiceSourceControl,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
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
      clientAffinityEnabled: pulumi.decodeOptional(
        map['clientAffinityEnabled'],
        pulumi.decodeBool,
      ),
      clientCertEnabled: pulumi.decodeOptional(
        map['clientCertEnabled'],
        pulumi.decodeBool,
      ),
      connectionStrings: pulumi.decodeOptional(
        map['connectionStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppServiceConnectionString.fromMap,
        ),
      ),
      customDomainVerificationId: pulumi.decodeOptional(
        map['customDomainVerificationId'],
        pulumi.decodeString,
      ),
      defaultSiteHostname: pulumi.decodeOptional(
        map['defaultSiteHostname'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      httpsOnly: pulumi.decodeOptional(map['httpsOnly'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundIpAddressLists: pulumi.decodeOptional(
        map['outboundIpAddressLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outboundIpAddresses: pulumi.decodeOptional(
        map['outboundIpAddresses'],
        pulumi.decodeString,
      ),
      possibleOutboundIpAddressLists: pulumi.decodeOptional(
        map['possibleOutboundIpAddressLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      possibleOutboundIpAddresses: pulumi.decodeOptional(
        map['possibleOutboundIpAddresses'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteConfigs: pulumi.decodeOptional(
        map['siteConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppServiceSiteConfig.fromMap),
      ),
      siteCredentials: pulumi.decodeOptional(
        map['siteCredentials'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppServiceSiteCredential.fromMap),
      ),
      sourceControls: pulumi.decodeOptional(
        map['sourceControls'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppServiceSourceControl.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
