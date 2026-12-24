// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_additional_location.dart';
import 'get_service_hostname_configuration.dart';
import 'get_service_identity.dart';
import 'get_service_tenant_access.dart';

/// Result data returned by getService.
class const GetServiceResult({
  /// Zero or more `additionalLocation` blocks as defined below
  final List<GetServiceAdditionalLocation>? additionalLocations,

  /// The URL for the Developer Portal associated with this API Management service.
  final String? developerPortalUrl,

  /// Gateway URL of the API Management service in the Region.
  final String? gatewayRegionalUrl,

  /// The URL for the API Management Service's Gateway.
  final String? gatewayUrl,

  /// A `hostnameConfiguration` block as defined below.
  final List<GetServiceHostnameConfiguration>? hostnameConfigurations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetServiceIdentity>? identities,

  /// The location name of the additional region among Azure Data center regions.
  final String? location,

  /// The URL for the Management API.
  final String? managementApiUrl,
  final String? name,

  /// The email address from which the notification will be sent.
  final String? notificationSenderEmail,

  /// The URL of the Publisher Portal.
  final String? portalUrl,

  /// Private IP addresses of the API Management service in the additional location, for instances using virtual network mode.
  final List<String>? privateIpAddresses,

  /// ID of the standard SKU IPv4 Public IP. Available only for Premium SKU deployed in a virtual network.
  final String? publicIpAddressId,

  /// Public Static Load Balanced IP addresses of the API Management service in the additional location. Available only for Basic, Standard and Premium SKU.
  final List<String>? publicIpAddresses,

  /// The email of Publisher/Company of the API Management Service.
  final String? publisherEmail,

  /// The name of the Publisher/Company of the API Management Service.
  final String? publisherName,
  final String? resourceGroupName,

  /// The SCM (Source Code Management) endpoint.
  final String? scmUrl,

  /// The SKU of the API Management Service consisting of the name and capacity, separated by an underscore.
  final String? skuName,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// A `tenantAccess` block as defined below.
  final List<GetServiceTenantAccess>? tenantAccesses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLocations': ?switch (additionalLocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceAdditionalLocation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'developerPortalUrl': ?developerPortalUrl,
      'gatewayRegionalUrl': ?gatewayRegionalUrl,
      'gatewayUrl': ?gatewayUrl,
      'hostnameConfigurations': ?switch (hostnameConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceHostnameConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'managementApiUrl': ?managementApiUrl,
      'name': ?name,
      'notificationSenderEmail': ?notificationSenderEmail,
      'portalUrl': ?portalUrl,
      'privateIpAddresses': ?privateIpAddresses,
      'publicIpAddressId': ?publicIpAddressId,
      'publicIpAddresses': ?publicIpAddresses,
      'publisherEmail': ?publisherEmail,
      'publisherName': ?publisherName,
      'resourceGroupName': ?resourceGroupName,
      'scmUrl': ?scmUrl,
      'skuName': ?skuName,
      'tags': ?tags,
      'tenantAccesses': ?switch (tenantAccesses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceTenantAccess, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLocations: pulumi.decodeOptional(
        map['additionalLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAdditionalLocation.fromMap,
        ),
      ),
      developerPortalUrl: pulumi.decodeOptional(
        map['developerPortalUrl'],
        pulumi.decodeString,
      ),
      gatewayRegionalUrl: pulumi.decodeOptional(
        map['gatewayRegionalUrl'],
        pulumi.decodeString,
      ),
      gatewayUrl: pulumi.decodeOptional(map['gatewayUrl'], pulumi.decodeString),
      hostnameConfigurations: pulumi.decodeOptional(
        map['hostnameConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceHostnameConfiguration.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetServiceIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementApiUrl: pulumi.decodeOptional(
        map['managementApiUrl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationSenderEmail: pulumi.decodeOptional(
        map['notificationSenderEmail'],
        pulumi.decodeString,
      ),
      portalUrl: pulumi.decodeOptional(map['portalUrl'], pulumi.decodeString),
      privateIpAddresses: pulumi.decodeOptional(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpAddressId: pulumi.decodeOptional(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeOptional(
        map['publicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publisherEmail: pulumi.decodeOptional(
        map['publisherEmail'],
        pulumi.decodeString,
      ),
      publisherName: pulumi.decodeOptional(
        map['publisherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scmUrl: pulumi.decodeOptional(map['scmUrl'], pulumi.decodeString),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantAccesses: pulumi.decodeOptional(
        map['tenantAccesses'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceTenantAccess.fromMap),
      ),
    );
  }
}
