// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_location_response.dart';
import 'api_management_service_identity_response.dart';
import 'api_management_service_sku_properties_response.dart';
import 'api_version_constraint_response.dart';
import 'certificate_configuration_response.dart';
import 'configuration_api_response.dart';
import 'hostname_configuration_response.dart';
import 'remote_private_endpoint_connection_wrapper_response.dart';
import 'system_data_response.dart';
import 'virtual_network_configuration_response.dart';

/// Result data returned by getApiManagementService.
class GetApiManagementServiceResult {
  /// Additional datacenter locations of the API Management service.
  final List<AdditionalLocationResponse>? additionalLocations;

  /// Control Plane Apis version constraint for the API Management service.
  final ApiVersionConstraintResponse? apiVersionConstraint;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// List of Certificates that need to be installed in the API Management service. Max supported certificates that can be installed is 10.
  final List<CertificateConfigurationResponse>? certificates;

  /// Configuration API configuration of the API Management service.
  final ConfigurationApiResponse? configurationApi;

  /// Creation UTC date of the API Management service.The date conforms to the following format: `yyyy-MM-ddTHH:mm:ssZ` as specified by the ISO 8601 standard.
  final String? createdAtUtc;

  /// Custom properties of the API Management service.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TripleDes168` will disable the cipher TLS_RSA_WITH_3DES_EDE_CBC_SHA for all TLS(1.0, 1.1 and 1.2).&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Tls11` can be used to disable just TLS 1.1.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Tls10` can be used to disable TLS 1.0 on an API Management service.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Tls11` can be used to disable just TLS 1.1 for communications with backends.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Tls10` can be used to disable TLS 1.0 for communications with backends.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Protocols.Server.Http2` can be used to enable HTTP2 protocol on an API Management service.&lt;/br&gt;Not specifying any of these properties on PATCH operation will reset omitted properties' values to their defaults. For all the settings except Http2 the default value is `True` if the service was created on or before April 1, 2018 and `False` otherwise. Http2 setting's default value is `False`.&lt;/br&gt;&lt;/br&gt;You can disable any of the following ciphers by using settings `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.[cipher_name]`: TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA, TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA, TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA, TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA, TLS_RSA_WITH_AES_128_GCM_SHA256, TLS_RSA_WITH_AES_256_CBC_SHA256, TLS_RSA_WITH_AES_128_CBC_SHA256, TLS_RSA_WITH_AES_256_CBC_SHA, TLS_RSA_WITH_AES_128_CBC_SHA. For example, `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_RSA_WITH_AES_128_CBC_SHA256`:`false`. The default value is `true` for them.&lt;/br&gt; Note: The following ciphers can't be disabled since they are required by internal platform components: TLS_AES_256_GCM_SHA384,TLS_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256,TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256
  final Map<String, String>? customProperties;

  /// Status of developer portal in this API Management service.
  final String? developerPortalStatus;

  /// DEveloper Portal endpoint URL of the API Management service.
  final String? developerPortalUrl;

  /// Property only valid for an Api Management service deployed in multiple locations. This can be used to disable the gateway in master region.
  final bool? disableGateway;

  /// Property only meant to be used for Consumption SKU Service. This enforces a client certificate to be presented on each request to the gateway. This also enables the ability to authenticate the certificate in the policy on the gateway.
  final bool? enableClientCertificate;

  /// ETag of the resource.
  final String? etag;

  /// Gateway URL of the API Management service in the Default Region.
  final String? gatewayRegionalUrl;

  /// Gateway URL of the API Management service.
  final String? gatewayUrl;

  /// Custom hostname configuration of the API Management service.
  final List<HostnameConfigurationResponse>? hostnameConfigurations;

  /// Resource ID.
  final String? id;

  /// Managed service identity of the Api Management service.
  final ApiManagementServiceIdentityResponse? identity;

  /// Status of legacy portal in the API Management service.
  final String? legacyPortalStatus;

  /// Resource location.
  final String? location;

  /// Management API endpoint URL of the API Management service.
  final String? managementApiUrl;

  /// Resource name.
  final String? name;

  /// Property can be used to enable NAT Gateway for this API Management service.
  final String? natGatewayState;

  /// Email address from which the notification will be sent.
  final String? notificationSenderEmail;

  /// Outbound public IPV4 address prefixes associated with NAT Gateway deployed service. Available only for Premium SKU on stv2 platform.
  final List<String>? outboundPublicIPAddresses;

  /// Compute Platform Version running the service in this location.
  final String? platformVersion;

  /// Publisher portal endpoint Url of the API Management service.
  final String? portalUrl;

  /// List of Private Endpoint Connections of this service.
  final List<RemotePrivateEndpointConnectionWrapperResponse>?
  privateEndpointConnections;

  /// Private Static Load Balanced IP addresses of the API Management service in Primary region which is deployed in an Internal Virtual Network. Available only for Basic, Standard, Premium and Isolated SKU.
  final List<String>? privateIPAddresses;

  /// The current provisioning state of the API Management service which can be one of the following: Created/Activating/Succeeded/Updating/Failed/Stopped/Terminating/TerminationFailed/Deleted.
  final String? provisioningState;

  /// Public Static Load Balanced IP addresses of the API Management service in Primary region. Available only for Basic, Standard, Premium and Isolated SKU.
  final List<String>? publicIPAddresses;

  /// Public Standard SKU IP V4 based IP address to be associated with Virtual Network deployed service in the region. Supported only for Developer and Premium SKU being deployed in Virtual Network.
  final String? publicIpAddressId;

  /// Whether or not public endpoint access is allowed for this API Management service.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'. If 'Disabled', private endpoints are the exclusive access method. Default value is 'Enabled'
  final String? publicNetworkAccess;

  /// Publisher email.
  final String? publisherEmail;

  /// Publisher name.
  final String? publisherName;

  /// Undelete Api Management Service if it was previously soft-deleted. If this flag is specified and set to True all other properties will be ignored.
  final bool? restore;

  /// SCM endpoint URL of the API Management service.
  final String? scmUrl;

  /// SKU properties of the API Management service.
  final ApiManagementServiceSkuPropertiesResponse? sku;

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The provisioning state of the API Management service, which is targeted by the long running operation started on the service.
  final String? targetProvisioningState;

  /// Resource type for API Management resource is set to Microsoft.ApiManagement.
  final String? type;

  /// Virtual network configuration of the API Management service.
  final VirtualNetworkConfigurationResponse? virtualNetworkConfiguration;

  /// The type of VPN in which API Management service needs to be configured in. None (Default Value) means the API Management service is not part of any Virtual Network, External means the API Management deployment is set up inside a Virtual Network having an Internet Facing Endpoint, and Internal means that API Management deployment is setup inside a Virtual Network having an Intranet Facing Endpoint only.
  final String? virtualNetworkType;

  /// A list of availability zones denoting where the resource needs to come from.
  final List<String>? zones;

  /// Creates a new [GetApiManagementServiceResult].
  /// [additionalLocations] Additional datacenter locations of the API Management service.
  /// [apiVersionConstraint] Control Plane Apis version constraint for the API Management service.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [certificates] List of Certificates that need to be installed in the API Management service. Max supported certificates that can be installed is 10.
  /// [configurationApi] Configuration API configuration of the API Management service.
  /// [createdAtUtc] Creation UTC date of the API Management service.The date conforms to the following format: `yyyy-MM-ddTHH:mm:ssZ` as specified by the ISO 8601 standard.
  /// [customProperties] Custom properties of the API Management service.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TripleDes168` will disable the cipher TLS_RSA_WITH_3DES_EDE_CBC_SHA for all TLS(1.0, 1.1 and 1.2).&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Tls11` can be used to disable just TLS 1.1.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Tls10` can be used to disable TLS 1.0 on an API Management service.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Tls11` can be used to disable just TLS 1.1 for communications with backends.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Tls10` can be used to disable TLS 1.0 for communications with backends.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Protocols.Server.Http2` can be used to enable HTTP2 protocol on an API Management service.&lt;/br&gt;Not specifying any of these properties on PATCH operation will reset omitted properties' values to their defaults. For all the settings except Http2 the default value is `True` if the service was created on or before April 1, 2018 and `False` otherwise. Http2 setting's default value is `False`.&lt;/br&gt;&lt;/br&gt;You can disable any of the following ciphers by using settings `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.[cipher_name]`: TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA, TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA, TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA, TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA, TLS_RSA_WITH_AES_128_GCM_SHA256, TLS_RSA_WITH_AES_256_CBC_SHA256, TLS_RSA_WITH_AES_128_CBC_SHA256, TLS_RSA_WITH_AES_256_CBC_SHA, TLS_RSA_WITH_AES_128_CBC_SHA. For example, `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_RSA_WITH_AES_128_CBC_SHA256`:`false`. The default value is `true` for them.&lt;/br&gt; Note: The following ciphers can't be disabled since they are required by internal platform components: TLS_AES_256_GCM_SHA384,TLS_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256,TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256
  /// [developerPortalStatus] Status of developer portal in this API Management service.
  /// [developerPortalUrl] DEveloper Portal endpoint URL of the API Management service.
  /// [disableGateway] Property only valid for an Api Management service deployed in multiple locations. This can be used to disable the gateway in master region.
  /// [enableClientCertificate] Property only meant to be used for Consumption SKU Service. This enforces a client certificate to be presented on each request to the gateway. This also enables the ability to authenticate the certificate in the policy on the gateway.
  /// [etag] ETag of the resource.
  /// [gatewayRegionalUrl] Gateway URL of the API Management service in the Default Region.
  /// [gatewayUrl] Gateway URL of the API Management service.
  /// [hostnameConfigurations] Custom hostname configuration of the API Management service.
  /// [id] Resource ID.
  /// [identity] Managed service identity of the Api Management service.
  /// [legacyPortalStatus] Status of legacy portal in the API Management service.
  /// [location] Resource location.
  /// [managementApiUrl] Management API endpoint URL of the API Management service.
  /// [name] Resource name.
  /// [natGatewayState] Property can be used to enable NAT Gateway for this API Management service.
  /// [notificationSenderEmail] Email address from which the notification will be sent.
  /// [outboundPublicIPAddresses] Outbound public IPV4 address prefixes associated with NAT Gateway deployed service. Available only for Premium SKU on stv2 platform.
  /// [platformVersion] Compute Platform Version running the service in this location.
  /// [portalUrl] Publisher portal endpoint Url of the API Management service.
  /// [privateEndpointConnections] List of Private Endpoint Connections of this service.
  /// [privateIPAddresses] Private Static Load Balanced IP addresses of the API Management service in Primary region which is deployed in an Internal Virtual Network. Available only for Basic, Standard, Premium and Isolated SKU.
  /// [provisioningState] The current provisioning state of the API Management service which can be one of the following: Created/Activating/Succeeded/Updating/Failed/Stopped/Terminating/TerminationFailed/Deleted.
  /// [publicIPAddresses] Public Static Load Balanced IP addresses of the API Management service in Primary region. Available only for Basic, Standard, Premium and Isolated SKU.
  /// [publicIpAddressId] Public Standard SKU IP V4 based IP address to be associated with Virtual Network deployed service in the region. Supported only for Developer and Premium SKU being deployed in Virtual Network.
  /// [publicNetworkAccess] Whether or not public endpoint access is allowed for this API Management service.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'. If 'Disabled', private endpoints are the exclusive access method. Default value is 'Enabled'
  /// [publisherEmail] Publisher email.
  /// [publisherName] Publisher name.
  /// [restore] Undelete Api Management Service if it was previously soft-deleted. If this flag is specified and set to True all other properties will be ignored.
  /// [scmUrl] SCM endpoint URL of the API Management service.
  /// [sku] SKU properties of the API Management service.
  /// [systemData] Metadata pertaining to creation and last modification of the resource.
  /// [tags] Resource tags.
  /// [targetProvisioningState] The provisioning state of the API Management service, which is targeted by the long running operation started on the service.
  /// [type] Resource type for API Management resource is set to Microsoft.ApiManagement.
  /// [virtualNetworkConfiguration] Virtual network configuration of the API Management service.
  /// [virtualNetworkType] The type of VPN in which API Management service needs to be configured in. None (Default Value) means the API Management service is not part of any Virtual Network, External means the API Management deployment is set up inside a Virtual Network having an Internet Facing Endpoint, and Internal means that API Management deployment is setup inside a Virtual Network having an Intranet Facing Endpoint only.
  /// [zones] A list of availability zones denoting where the resource needs to come from.
  new({
    this.additionalLocations,
    this.apiVersionConstraint,
    this.azureApiVersion,
    this.certificates,
    this.configurationApi,
    this.createdAtUtc,
    this.customProperties,
    String? developerPortalStatus,
    this.developerPortalUrl,
    bool? disableGateway,
    bool? enableClientCertificate,
    this.etag,
    this.gatewayRegionalUrl,
    this.gatewayUrl,
    this.hostnameConfigurations,
    this.id,
    this.identity,
    String? legacyPortalStatus,
    this.location,
    this.managementApiUrl,
    this.name,
    String? natGatewayState,
    this.notificationSenderEmail,
    this.outboundPublicIPAddresses,
    this.platformVersion,
    this.portalUrl,
    this.privateEndpointConnections,
    this.privateIPAddresses,
    this.provisioningState,
    this.publicIPAddresses,
    this.publicIpAddressId,
    this.publicNetworkAccess,
    this.publisherEmail,
    this.publisherName,
    bool? restore,
    this.scmUrl,
    this.sku,
    this.systemData,
    this.tags,
    this.targetProvisioningState,
    this.type,
    this.virtualNetworkConfiguration,
    String? virtualNetworkType,
    this.zones,
  }) : developerPortalStatus = developerPortalStatus ?? 'Enabled',
       disableGateway = disableGateway ?? false,
       enableClientCertificate = enableClientCertificate ?? false,
       legacyPortalStatus = legacyPortalStatus ?? 'Enabled',
       natGatewayState = natGatewayState ?? 'Disabled',
       restore = restore ?? false,
       virtualNetworkType = virtualNetworkType ?? 'None';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLocations': ?switch (additionalLocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AdditionalLocationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'apiVersionConstraint': ?apiVersionConstraint?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'certificates': ?switch (certificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CertificateConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'configurationApi': ?configurationApi?.toMap(),
      'createdAtUtc': ?createdAtUtc,
      'customProperties': ?customProperties,
      'developerPortalStatus': ?developerPortalStatus,
      'developerPortalUrl': ?developerPortalUrl,
      'disableGateway': ?disableGateway,
      'enableClientCertificate': ?enableClientCertificate,
      'etag': ?etag,
      'gatewayRegionalUrl': ?gatewayRegionalUrl,
      'gatewayUrl': ?gatewayUrl,
      'hostnameConfigurations': ?switch (hostnameConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            HostnameConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identity': ?identity?.toMap(),
      'legacyPortalStatus': ?legacyPortalStatus,
      'location': ?location,
      'managementApiUrl': ?managementApiUrl,
      'name': ?name,
      'natGatewayState': ?natGatewayState,
      'notificationSenderEmail': ?notificationSenderEmail,
      'outboundPublicIPAddresses': ?outboundPublicIPAddresses,
      'platformVersion': ?platformVersion,
      'portalUrl': ?portalUrl,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RemotePrivateEndpointConnectionWrapperResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateIPAddresses': ?privateIPAddresses,
      'provisioningState': ?provisioningState,
      'publicIPAddresses': ?publicIPAddresses,
      'publicIpAddressId': ?publicIpAddressId,
      'publicNetworkAccess': ?publicNetworkAccess,
      'publisherEmail': ?publisherEmail,
      'publisherName': ?publisherName,
      'restore': ?restore,
      'scmUrl': ?scmUrl,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetProvisioningState': ?targetProvisioningState,
      'type': ?type,
      'virtualNetworkConfiguration': ?virtualNetworkConfiguration?.toMap(),
      'virtualNetworkType': ?virtualNetworkType,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLocations: pulumi.decodeOptional(
        map['additionalLocations'],
        (value) =>
            pulumi.decodeObjectList(value, AdditionalLocationResponse.fromMap),
      ),
      apiVersionConstraint: pulumi.decodeNullableObject(
        map['apiVersionConstraint'],
        ApiVersionConstraintResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateConfigurationResponse.fromMap,
        ),
      ),
      configurationApi: pulumi.decodeNullableObject(
        map['configurationApi'],
        ConfigurationApiResponse.fromMap,
      ),
      createdAtUtc: pulumi.decodeOptional(
        map['createdAtUtc'],
        pulumi.decodeString,
      ),
      customProperties: pulumi.decodeOptional(
        map['customProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      developerPortalStatus: pulumi.decodeOptional(
        map['developerPortalStatus'],
        pulumi.decodeString,
      ),
      developerPortalUrl: pulumi.decodeOptional(
        map['developerPortalUrl'],
        pulumi.decodeString,
      ),
      disableGateway: pulumi.decodeOptional(
        map['disableGateway'],
        pulumi.decodeBool,
      ),
      enableClientCertificate: pulumi.decodeOptional(
        map['enableClientCertificate'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      gatewayRegionalUrl: pulumi.decodeOptional(
        map['gatewayRegionalUrl'],
        pulumi.decodeString,
      ),
      gatewayUrl: pulumi.decodeOptional(map['gatewayUrl'], pulumi.decodeString),
      hostnameConfigurations: pulumi.decodeOptional(
        map['hostnameConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          HostnameConfigurationResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ApiManagementServiceIdentityResponse.fromMap,
      ),
      legacyPortalStatus: pulumi.decodeOptional(
        map['legacyPortalStatus'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementApiUrl: pulumi.decodeOptional(
        map['managementApiUrl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      natGatewayState: pulumi.decodeOptional(
        map['natGatewayState'],
        pulumi.decodeString,
      ),
      notificationSenderEmail: pulumi.decodeOptional(
        map['notificationSenderEmail'],
        pulumi.decodeString,
      ),
      outboundPublicIPAddresses: pulumi.decodeOptional(
        map['outboundPublicIPAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      platformVersion: pulumi.decodeOptional(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      portalUrl: pulumi.decodeOptional(map['portalUrl'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          RemotePrivateEndpointConnectionWrapperResponse.fromMap,
        ),
      ),
      privateIPAddresses: pulumi.decodeOptional(
        map['privateIPAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddresses: pulumi.decodeOptional(
        map['publicIPAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpAddressId: pulumi.decodeOptional(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      publisherEmail: pulumi.decodeOptional(
        map['publisherEmail'],
        pulumi.decodeString,
      ),
      publisherName: pulumi.decodeOptional(
        map['publisherName'],
        pulumi.decodeString,
      ),
      restore: pulumi.decodeOptional(map['restore'], pulumi.decodeBool),
      scmUrl: pulumi.decodeOptional(map['scmUrl'], pulumi.decodeString),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        ApiManagementServiceSkuPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetProvisioningState: pulumi.decodeOptional(
        map['targetProvisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworkConfiguration: pulumi.decodeNullableObject(
        map['virtualNetworkConfiguration'],
        VirtualNetworkConfigurationResponse.fromMap,
      ),
      virtualNetworkType: pulumi.decodeOptional(
        map['virtualNetworkType'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
