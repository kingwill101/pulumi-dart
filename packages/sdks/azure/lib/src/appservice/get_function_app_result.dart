// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_app_connection_string.dart';
import 'get_function_app_identity.dart';
import 'get_function_app_site_config.dart';
import 'get_function_app_site_credential.dart';
import 'get_function_app_source_control.dart';

/// Result data returned by getFunctionApp.
class const GetFunctionAppResult({
  /// The ID of the App Service Plan within which to create this Function App.
  final String? appServicePlanId,

  /// A key-value pair of App Settings.
  final Map<String, String>? appSettings,

  /// The mode of the Function App's client certificates requirement for incoming requests.
  final String? clientCertMode,

  /// An `connectionString` block as defined below.
  final List<GetFunctionAppConnectionString>? connectionStrings,

  /// An identifier used by App Service to perform domain ownership verification via DNS TXT record.
  final String? customDomainVerificationId,

  /// The default hostname associated with the Function App.
  final String? defaultHostname,

  /// Is the Function App enabled?
  final bool? enabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetFunctionAppIdentity>? identities,
  final String? location,

  /// The name for this IP Restriction.
  final String? name,

  /// A string indicating the Operating System type for this function app.
  final String? osType,

  /// A comma separated list of outbound IP addresses.
  final String? outboundIpAddresses,

  /// A comma separated list of outbound IP addresses, not all of which are necessarily in use. Superset of `outboundIpAddresses`.
  final String? possibleOutboundIpAddresses,
  final String? resourceGroupName,
  final List<GetFunctionAppSiteConfig>? siteConfigs,

  /// A `siteCredential` block as defined below, which contains the site-level credentials used to publish to this App Service.
  final List<GetFunctionAppSiteCredential>? siteCredentials,

  /// A `sourceControl` block as defined below.
  final List<GetFunctionAppSourceControl>? sourceControls,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServicePlanId': ?appServicePlanId,
      'appSettings': ?appSettings,
      'clientCertMode': ?clientCertMode,
      'connectionStrings': ?switch (connectionStrings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionAppConnectionString,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customDomainVerificationId': ?customDomainVerificationId,
      'defaultHostname': ?defaultHostname,
      'enabled': ?enabled,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFunctionAppIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'outboundIpAddresses': ?outboundIpAddresses,
      'possibleOutboundIpAddresses': ?possibleOutboundIpAddresses,
      'resourceGroupName': ?resourceGroupName,
      'siteConfigs': ?switch (siteConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionAppSiteConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'siteCredentials': ?switch (siteCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionAppSiteCredential,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceControls': ?switch (sourceControls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionAppSourceControl,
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
      clientCertMode: pulumi.decodeOptional(
        map['clientCertMode'],
        pulumi.decodeString,
      ),
      connectionStrings: pulumi.decodeOptional(
        map['connectionStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionAppConnectionString.fromMap,
        ),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionAppIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      outboundIpAddresses: pulumi.decodeOptional(
        map['outboundIpAddresses'],
        pulumi.decodeString,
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
            pulumi.decodeObjectList(value, GetFunctionAppSiteConfig.fromMap),
      ),
      siteCredentials: pulumi.decodeOptional(
        map['siteCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionAppSiteCredential.fromMap,
        ),
      ),
      sourceControls: pulumi.decodeOptional(
        map['sourceControls'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionAppSourceControl.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
