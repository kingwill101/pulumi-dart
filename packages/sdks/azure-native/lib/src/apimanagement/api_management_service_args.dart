// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_location.dart';
import 'api_management_service_identity.dart';
import 'api_management_service_sku_properties.dart';
import 'api_version_constraint.dart';
import 'certificate_configuration.dart';
import 'configuration_api.dart';
import 'hostname_configuration.dart';
import 'remote_private_endpoint_connection_wrapper.dart';
import 'virtual_network_configuration.dart';

/// {@template pulumi_apimanagement_api_management_service_args_doc}
/// The set of arguments for ApiManagementService.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_management_service_args_doc}
class ApiManagementServiceArgs {
  /// Additional datacenter locations of the API Management service.
  final pulumi.Input<List<AdditionalLocation>?>? additionalLocations;

  /// Control Plane Apis version constraint for the API Management service.
  final pulumi.Input<ApiVersionConstraint?>? apiVersionConstraint;

  /// List of Certificates that need to be installed in the API Management service. Max supported certificates that can be installed is 10.
  final pulumi.Input<List<CertificateConfiguration>?>? certificates;

  /// Configuration API configuration of the API Management service.
  final pulumi.Input<ConfigurationApi?>? configurationApi;

  /// Custom properties of the API Management service.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TripleDes168` will disable the cipher TLS_RSA_WITH_3DES_EDE_CBC_SHA for all TLS(1.0, 1.1 and 1.2).&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Tls11` can be used to disable just TLS 1.1.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Tls10` can be used to disable TLS 1.0 on an API Management service.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Tls11` can be used to disable just TLS 1.1 for communications with backends.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Tls10` can be used to disable TLS 1.0 for communications with backends.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Protocols.Server.Http2` can be used to enable HTTP2 protocol on an API Management service.&lt;/br&gt;Not specifying any of these properties on PATCH operation will reset omitted properties' values to their defaults. For all the settings except Http2 the default value is `True` if the service was created on or before April 1, 2018 and `False` otherwise. Http2 setting's default value is `False`.&lt;/br&gt;&lt;/br&gt;You can disable any of the following ciphers by using settings `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.[cipher_name]`: TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA, TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA, TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA, TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA, TLS_RSA_WITH_AES_128_GCM_SHA256, TLS_RSA_WITH_AES_256_CBC_SHA256, TLS_RSA_WITH_AES_128_CBC_SHA256, TLS_RSA_WITH_AES_256_CBC_SHA, TLS_RSA_WITH_AES_128_CBC_SHA. For example, `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_RSA_WITH_AES_128_CBC_SHA256`:`false`. The default value is `true` for them.&lt;/br&gt; Note: The following ciphers can't be disabled since they are required by internal platform components: TLS_AES_256_GCM_SHA384,TLS_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256,TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256
  final pulumi.Input<Map<String, String>?>? customProperties;

  /// Status of developer portal in this API Management service.
  final pulumi.Input<dynamic>? developerPortalStatus;

  /// Property only valid for an Api Management service deployed in multiple locations. This can be used to disable the gateway in master region.
  final pulumi.Input<bool?>? disableGateway;

  /// Property only meant to be used for Consumption SKU Service. This enforces a client certificate to be presented on each request to the gateway. This also enables the ability to authenticate the certificate in the policy on the gateway.
  final pulumi.Input<bool?>? enableClientCertificate;

  /// Custom hostname configuration of the API Management service.
  final pulumi.Input<List<HostnameConfiguration>?>? hostnameConfigurations;

  /// Managed service identity of the Api Management service.
  final pulumi.Input<ApiManagementServiceIdentity?>? identity;

  /// Status of legacy portal in the API Management service.
  final pulumi.Input<dynamic>? legacyPortalStatus;

  /// Resource location.
  final pulumi.Input<String?>? location;

  /// Property can be used to enable NAT Gateway for this API Management service.
  final pulumi.Input<dynamic>? natGatewayState;

  /// Email address from which the notification will be sent.
  final pulumi.Input<String?>? notificationSenderEmail;

  /// List of Private Endpoint Connections of this service.
  final pulumi.Input<List<RemotePrivateEndpointConnectionWrapper>?>?
  privateEndpointConnections;

  /// Public Standard SKU IP V4 based IP address to be associated with Virtual Network deployed service in the region. Supported only for Developer and Premium SKU being deployed in Virtual Network.
  final pulumi.Input<String?>? publicIpAddressId;

  /// Whether or not public endpoint access is allowed for this API Management service.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'. If 'Disabled', private endpoints are the exclusive access method. Default value is 'Enabled'
  final pulumi.Input<dynamic>? publicNetworkAccess;

  /// Publisher email.
  final pulumi.Input<String> publisherEmail;

  /// Publisher name.
  final pulumi.Input<String> publisherName;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Undelete Api Management Service if it was previously soft-deleted. If this flag is specified and set to True all other properties will be ignored.
  final pulumi.Input<bool?>? restore;

  /// The name of the API Management service.
  final pulumi.Input<String?>? serviceName;

  /// SKU properties of the API Management service.
  final pulumi.Input<ApiManagementServiceSkuProperties> sku;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Virtual network configuration of the API Management service.
  final pulumi.Input<VirtualNetworkConfiguration?>? virtualNetworkConfiguration;

  /// The type of VPN in which API Management service needs to be configured in. None (Default Value) means the API Management service is not part of any Virtual Network, External means the API Management deployment is set up inside a Virtual Network having an Internet Facing Endpoint, and Internal means that API Management deployment is setup inside a Virtual Network having an Intranet Facing Endpoint only.
  final pulumi.Input<dynamic>? virtualNetworkType;

  /// A list of availability zones denoting where the resource needs to come from.
  final pulumi.Input<List<String>?>? zones;

  /// Creates a new [ApiManagementServiceArgs].
  /// [additionalLocations] Additional datacenter locations of the API Management service.
  /// [apiVersionConstraint] Control Plane Apis version constraint for the API Management service.
  /// [certificates] List of Certificates that need to be installed in the API Management service. Max supported certificates that can be installed is 10.
  /// [configurationApi] Configuration API configuration of the API Management service.
  /// [customProperties] Custom properties of the API Management service.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TripleDes168` will disable the cipher TLS_RSA_WITH_3DES_EDE_CBC_SHA for all TLS(1.0, 1.1 and 1.2).&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Tls11` can be used to disable just TLS 1.1.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Tls10` can be used to disable TLS 1.0 on an API Management service.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Tls11` can be used to disable just TLS 1.1 for communications with backends.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Tls10` can be used to disable TLS 1.0 for communications with backends.&lt;/br&gt;Setting `Microsoft.WindowsAzure.ApiManagement.Gateway.Protocols.Server.Http2` can be used to enable HTTP2 protocol on an API Management service.&lt;/br&gt;Not specifying any of these properties on PATCH operation will reset omitted properties' values to their defaults. For all the settings except Http2 the default value is `True` if the service was created on or before April 1, 2018 and `False` otherwise. Http2 setting's default value is `False`.&lt;/br&gt;&lt;/br&gt;You can disable any of the following ciphers by using settings `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.[cipher_name]`: TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA, TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA, TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA, TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA, TLS_RSA_WITH_AES_128_GCM_SHA256, TLS_RSA_WITH_AES_256_CBC_SHA256, TLS_RSA_WITH_AES_128_CBC_SHA256, TLS_RSA_WITH_AES_256_CBC_SHA, TLS_RSA_WITH_AES_128_CBC_SHA. For example, `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_RSA_WITH_AES_128_CBC_SHA256`:`false`. The default value is `true` for them.&lt;/br&gt; Note: The following ciphers can't be disabled since they are required by internal platform components: TLS_AES_256_GCM_SHA384,TLS_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256,TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384,TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256
  /// [developerPortalStatus] Status of developer portal in this API Management service.
  /// [disableGateway] Property only valid for an Api Management service deployed in multiple locations. This can be used to disable the gateway in master region.
  /// [enableClientCertificate] Property only meant to be used for Consumption SKU Service. This enforces a client certificate to be presented on each request to the gateway. This also enables the ability to authenticate the certificate in the policy on the gateway.
  /// [hostnameConfigurations] Custom hostname configuration of the API Management service.
  /// [identity] Managed service identity of the Api Management service.
  /// [legacyPortalStatus] Status of legacy portal in the API Management service.
  /// [location] Resource location.
  /// [natGatewayState] Property can be used to enable NAT Gateway for this API Management service.
  /// [notificationSenderEmail] Email address from which the notification will be sent.
  /// [privateEndpointConnections] List of Private Endpoint Connections of this service.
  /// [publicIpAddressId] Public Standard SKU IP V4 based IP address to be associated with Virtual Network deployed service in the region. Supported only for Developer and Premium SKU being deployed in Virtual Network.
  /// [publicNetworkAccess] Whether or not public endpoint access is allowed for this API Management service.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'. If 'Disabled', private endpoints are the exclusive access method. Default value is 'Enabled'
  /// [publisherEmail] Publisher email.
  /// [publisherName] Publisher name.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [restore] Undelete Api Management Service if it was previously soft-deleted. If this flag is specified and set to True all other properties will be ignored.
  /// [serviceName] The name of the API Management service.
  /// [sku] SKU properties of the API Management service.
  /// [tags] Resource tags.
  /// [virtualNetworkConfiguration] Virtual network configuration of the API Management service.
  /// [virtualNetworkType] The type of VPN in which API Management service needs to be configured in. None (Default Value) means the API Management service is not part of any Virtual Network, External means the API Management deployment is set up inside a Virtual Network having an Internet Facing Endpoint, and Internal means that API Management deployment is setup inside a Virtual Network having an Intranet Facing Endpoint only.
  /// [zones] A list of availability zones denoting where the resource needs to come from.
  new({
    this.additionalLocations,
    this.apiVersionConstraint,
    this.certificates,
    this.configurationApi,
    this.customProperties,
    pulumi.Input<dynamic>? developerPortalStatus,
    pulumi.Input<bool?>? disableGateway,
    pulumi.Input<bool?>? enableClientCertificate,
    this.hostnameConfigurations,
    this.identity,
    pulumi.Input<dynamic>? legacyPortalStatus,
    this.location,
    pulumi.Input<dynamic>? natGatewayState,
    this.notificationSenderEmail,
    this.privateEndpointConnections,
    this.publicIpAddressId,
    this.publicNetworkAccess,
    required this.publisherEmail,
    required this.publisherName,
    required this.resourceGroupName,
    pulumi.Input<bool?>? restore,
    this.serviceName,
    required this.sku,
    this.tags,
    this.virtualNetworkConfiguration,
    pulumi.Input<dynamic>? virtualNetworkType,
    this.zones,
  }) : developerPortalStatus =
           developerPortalStatus ?? pulumi.Input.fromValue('Enabled'),
       disableGateway = disableGateway ?? pulumi.Input.fromValue(false),
       enableClientCertificate =
           enableClientCertificate ?? pulumi.Input.fromValue(false),
       legacyPortalStatus =
           legacyPortalStatus ?? pulumi.Input.fromValue('Enabled'),
       natGatewayState = natGatewayState ?? pulumi.Input.fromValue('Disabled'),
       restore = restore ?? pulumi.Input.fromValue(false),
       virtualNetworkType =
           virtualNetworkType ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AdditionalLocation>,
            List<Map<String, dynamic>>
          >(
            additionalLocations,
            (value) =>
                pulumi.Input.encodeList<
                  AdditionalLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiVersionConstraint':
          ?pulumi.Input.mapOptionalInputValue<
            ApiVersionConstraint,
            Map<String, dynamic>
          >(apiVersionConstraint, (value) => value.toMap()),
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateConfiguration>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationApi':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationApi,
            Map<String, dynamic>
          >(configurationApi, (value) => value.toMap()),
      'customProperties': ?customProperties,
      'developerPortalStatus': ?developerPortalStatus,
      'disableGateway': ?disableGateway,
      'enableClientCertificate': ?enableClientCertificate,
      'hostnameConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<HostnameConfiguration>,
            List<Map<String, dynamic>>
          >(
            hostnameConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  HostnameConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ApiManagementServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'legacyPortalStatus': ?legacyPortalStatus,
      'location': ?location,
      'natGatewayState': ?natGatewayState,
      'notificationSenderEmail': ?notificationSenderEmail,
      'privateEndpointConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<RemotePrivateEndpointConnectionWrapper>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  RemotePrivateEndpointConnectionWrapper,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicIpAddressId': ?publicIpAddressId,
      'publicNetworkAccess': ?publicNetworkAccess,
      'publisherEmail': publisherEmail,
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
      'restore': ?restore,
      'serviceName': ?serviceName,
      'sku':
          pulumi.Input.mapInputValue<
            ApiManagementServiceSkuProperties,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'virtualNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkConfiguration,
            Map<String, dynamic>
          >(virtualNetworkConfiguration, (value) => value.toMap()),
      'virtualNetworkType': ?virtualNetworkType,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLocations: pulumi.decodeOptionalInput(
        map['additionalLocations'],
        (value) => pulumi.decodeObjectList(value, AdditionalLocation.fromMap),
      ),
      apiVersionConstraint: pulumi.decodeOptionalObjectInput(
        map['apiVersionConstraint'],
        ApiVersionConstraint.fromMap,
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) =>
            pulumi.decodeObjectList(value, CertificateConfiguration.fromMap),
      ),
      configurationApi: pulumi.decodeOptionalObjectInput(
        map['configurationApi'],
        ConfigurationApi.fromMap,
      ),
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      developerPortalStatus: pulumi.decodeOptionalInput(
        map['developerPortalStatus'],
        (value) => value,
      ),
      disableGateway: pulumi.decodeOptionalInput(
        map['disableGateway'],
        pulumi.decodeBool,
      ),
      enableClientCertificate: pulumi.decodeOptionalInput(
        map['enableClientCertificate'],
        pulumi.decodeBool,
      ),
      hostnameConfigurations: pulumi.decodeOptionalInput(
        map['hostnameConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, HostnameConfiguration.fromMap),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ApiManagementServiceIdentity.fromMap,
      ),
      legacyPortalStatus: pulumi.decodeOptionalInput(
        map['legacyPortalStatus'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      natGatewayState: pulumi.decodeOptionalInput(
        map['natGatewayState'],
        (value) => value,
      ),
      notificationSenderEmail: pulumi.decodeOptionalInput(
        map['notificationSenderEmail'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptionalInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          RemotePrivateEndpointConnectionWrapper.fromMap,
        ),
      ),
      publicIpAddressId: pulumi.decodeOptionalInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      publisherEmail: pulumi.decodeInput(
        map['publisherEmail'],
        pulumi.decodeString,
      ),
      publisherName: pulumi.decodeInput(
        map['publisherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restore: pulumi.decodeOptionalInput(map['restore'], pulumi.decodeBool),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(
        map['sku'],
        ApiManagementServiceSkuProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['virtualNetworkConfiguration'],
        VirtualNetworkConfiguration.fromMap,
      ),
      virtualNetworkType: pulumi.decodeOptionalInput(
        map['virtualNetworkType'],
        (value) => value,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
