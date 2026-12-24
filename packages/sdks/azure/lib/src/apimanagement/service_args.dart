// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_additional_location.dart';
import 'service_certificate.dart';
import 'service_delegation.dart';
import 'service_hostname_configuration.dart';
import 'service_identity.dart';
import 'service_protocols.dart';
import 'service_security.dart';
import 'service_sign_in.dart';
import 'service_sign_up.dart';
import 'service_tenant_access.dart';
import 'service_virtual_network_configuration.dart';

/// {@template pulumi_apimanagement_service_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_service_service_args_doc}
class const ServiceArgs({
  /// One or more `additionalLocation` blocks as defined below.
  final pulumi.Input<List<ServiceAdditionalLocation>?>? additionalLocations,

  /// One or more `certificate` blocks (up to 10) as defined below.
  final pulumi.Input<List<ServiceCertificate>?>? certificates,

  /// Enforce a client certificate to be presented on each request to the gateway? This is only supported when SKU type is `Consumption`.
  final pulumi.Input<bool?>? clientCertificateEnabled,

  /// A `delegation` block as defined below.
  final pulumi.Input<ServiceDelegation?>? delegation,

  /// Disable the gateway in main region? This is only supported when `additionalLocation` is set.
  final pulumi.Input<bool?>? gatewayDisabled,

  /// A `hostnameConfiguration` block as defined below.
  final pulumi.Input<ServiceHostnameConfiguration?>? hostnameConfiguration,

  /// An `identity` block as defined below.
  final pulumi.Input<ServiceIdentity?>? identity,

  /// The Azure location where the API Management Service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The version which the control plane API calls to API Management service are limited with version equal to or newer than.
  final pulumi.Input<String?>? minApiVersion,

  /// The name of the API Management Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Email address from which the notification will be sent.
  final pulumi.Input<String?>? notificationSenderEmail,

  /// A `protocols` block as defined below.
  final pulumi.Input<ServiceProtocols?>? protocols,

  /// ID of a standard SKU IPv4 Public IP.
  ///
  /// &gt; **Note:** Custom public IPs are only supported on the `Premium` and `Developer` tiers when deployed in a virtual network.
  final pulumi.Input<String?>? publicIpAddressId,

  /// Is public access to the service allowed? Defaults to `true`.
  ///
  /// &gt; **Note:** This option is applicable only to the Management plane, not the API gateway or Developer portal. It is required to be `true` on the creation.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The email of publisher/company.
  required final pulumi.Input<String> publisherEmail,

  /// The name of publisher/company.
  required final pulumi.Input<String> publisherName,

  /// The name of the Resource Group in which the API Management Service should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `security` block as defined below.
  final pulumi.Input<ServiceSecurity?>? security,

  /// A `signIn` block as defined below.
  final pulumi.Input<ServiceSignIn?>? signIn,

  /// A `signUp` block as defined below.
  final pulumi.Input<ServiceSignUp?>? signUp,

  /// `skuName` is a string consisting of two parts separated by an underscore(\_). The first part is the `name`, valid values include: `Consumption`, `Developer`, `Basic`, `BasicV2`, `Standard`, `StandardV2`, `Premium` and `PremiumV2`. The second part is the `capacity` (e.g. the number of deployed units of the `sku`), which must be a positive `integer` (e.g. `Developer_1`).
  ///
  /// &gt; **Note:** Premium SKUs are limited to a default maximum of 12 (i.e. `Premium_12`), this can, however, be increased via support request.
  ///
  /// &gt; **Note:** Consumption SKU capacity should be 0 (e.g. `Consumption_0`) as this tier includes automatic scaling.
  required final pulumi.Input<String> skuName,

  /// A mapping of tags assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `tenantAccess` block as defined below.
  final pulumi.Input<ServiceTenantAccess?>? tenantAccess,

  /// A `virtualNetworkConfiguration` block as defined below. Required when `virtualNetworkType` is `External` or `Internal`.
  final pulumi.Input<ServiceVirtualNetworkConfiguration?>?
  virtualNetworkConfiguration,

  /// The type of virtual network you want to use, valid values include: `None`, `External`, `Internal`. Defaults to `None`.
  ///
  /// &gt; **Note:** Please ensure that in the subnet, inbound port 3443 is open when `virtualNetworkType` is `Internal` or `External`. Additionally, please ensure other necessary ports are open according to [api management network configuration](https://learn.microsoft.com/azure/api-management/virtual-network-reference).
  final pulumi.Input<String?>? virtualNetworkType,

  /// Specifies a list of Availability Zones in which this API Management service should be located.
  ///
  /// &gt; **Note:** Availability zones are only supported in the Premium tier.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAdditionalLocation>,
            List<Map<String, dynamic>>
          >(
            additionalLocations,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAdditionalLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientCertificateEnabled': ?clientCertificateEnabled,
      'delegation':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceDelegation,
            Map<String, dynamic>
          >(delegation, (value) => value.toMap()),
      'gatewayDisabled': ?gatewayDisabled,
      'hostnameConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceHostnameConfiguration,
            Map<String, dynamic>
          >(hostnameConfiguration, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'minApiVersion': ?minApiVersion,
      'name': ?name,
      'notificationSenderEmail': ?notificationSenderEmail,
      'protocols':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceProtocols,
            Map<String, dynamic>
          >(protocols, (value) => value.toMap()),
      'publicIpAddressId': ?publicIpAddressId,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'publisherEmail': publisherEmail,
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
      'security':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSecurity,
            Map<String, dynamic>
          >(security, (value) => value.toMap()),
      'signIn':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSignIn,
            Map<String, dynamic>
          >(signIn, (value) => value.toMap()),
      'signUp':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSignUp,
            Map<String, dynamic>
          >(signUp, (value) => value.toMap()),
      'skuName': skuName,
      'tags': ?tags,
      'tenantAccess':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTenantAccess,
            Map<String, dynamic>
          >(tenantAccess, (value) => value.toMap()),
      'virtualNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceVirtualNetworkConfiguration,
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
        (value) =>
            pulumi.decodeObjectList(value, ServiceAdditionalLocation.fromMap),
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(value, ServiceCertificate.fromMap),
      ),
      clientCertificateEnabled: pulumi.decodeOptionalInput(
        map['clientCertificateEnabled'],
        pulumi.decodeBool,
      ),
      delegation: pulumi.decodeOptionalObjectInput(
        map['delegation'],
        ServiceDelegation.fromMap,
      ),
      gatewayDisabled: pulumi.decodeOptionalInput(
        map['gatewayDisabled'],
        pulumi.decodeBool,
      ),
      hostnameConfiguration: pulumi.decodeOptionalObjectInput(
        map['hostnameConfiguration'],
        ServiceHostnameConfiguration.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minApiVersion: pulumi.decodeOptionalInput(
        map['minApiVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationSenderEmail: pulumi.decodeOptionalInput(
        map['notificationSenderEmail'],
        pulumi.decodeString,
      ),
      protocols: pulumi.decodeOptionalObjectInput(
        map['protocols'],
        ServiceProtocols.fromMap,
      ),
      publicIpAddressId: pulumi.decodeOptionalInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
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
      security: pulumi.decodeOptionalObjectInput(
        map['security'],
        ServiceSecurity.fromMap,
      ),
      signIn: pulumi.decodeOptionalObjectInput(
        map['signIn'],
        ServiceSignIn.fromMap,
      ),
      signUp: pulumi.decodeOptionalObjectInput(
        map['signUp'],
        ServiceSignUp.fromMap,
      ),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantAccess: pulumi.decodeOptionalObjectInput(
        map['tenantAccess'],
        ServiceTenantAccess.fromMap,
      ),
      virtualNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['virtualNetworkConfiguration'],
        ServiceVirtualNetworkConfiguration.fromMap,
      ),
      virtualNetworkType: pulumi.decodeOptionalInput(
        map['virtualNetworkType'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
