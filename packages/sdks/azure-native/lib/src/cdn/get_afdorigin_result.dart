// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';
import 'shared_private_link_resource_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAFDOrigin.
class GetAFDOriginResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Resource reference to the Azure origin resource.
  final ResourceReferenceResponse? azureOrigin;
  final String? deploymentStatus;

  /// Whether to enable health probes to be made against backends defined under backendPools. Health probes can only be disabled if there is a single enabled backend in single enabled backend pool.
  final String? enabledState;

  /// Whether to enable certificate name check at origin level
  final bool? enforceCertificateNameCheck;

  /// The address of the origin. Domain names, IPv4 addresses, and IPv6 addresses are supported.This should be unique across all origins in an endpoint.
  final String? hostName;

  /// The value of the HTTP port. Must be between 1 and 65535.
  final int? httpPort;

  /// The value of the HTTPS port. Must be between 1 and 65535.
  final int? httpsPort;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The name of the resource
  final String? name;

  /// The name of the origin group which contains this origin.
  final String? originGroupName;

  /// The host header value sent to the origin with each request. If you leave this blank, the request hostname determines this value. Azure Front Door origins, such as Web Apps, Blob Storage, and Cloud Services require this host header value to match the origin hostname by default. This overrides the host header defined at Endpoint
  final String? originHostHeader;

  /// Priority of origin in given origin group for load balancing. Higher priorities will not be used for load balancing if any lower priority origin is healthy.Must be between 1 and 5
  final int? priority;

  /// Provisioning status
  final String? provisioningState;

  /// The properties of the private link resource for private origin.
  final SharedPrivateLinkResourcePropertiesResponse? sharedPrivateLinkResource;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Weight of the origin in given origin group for load balancing. Must be between 1 and 1000
  final int? weight;

  /// Creates a new [GetAFDOriginResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [azureOrigin] Resource reference to the Azure origin resource.
  /// [deploymentStatus] Optional.
  /// [enabledState] Whether to enable health probes to be made against backends defined under backendPools. Health probes can only be disabled if there is a single enabled backend in single enabled backend pool.
  /// [enforceCertificateNameCheck] Whether to enable certificate name check at origin level
  /// [hostName] The address of the origin. Domain names, IPv4 addresses, and IPv6 addresses are supported.This should be unique across all origins in an endpoint.
  /// [httpPort] The value of the HTTP port. Must be between 1 and 65535.
  /// [httpsPort] The value of the HTTPS port. Must be between 1 and 65535.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [name] The name of the resource
  /// [originGroupName] The name of the origin group which contains this origin.
  /// [originHostHeader] The host header value sent to the origin with each request. If you leave this blank, the request hostname determines this value. Azure Front Door origins, such as Web Apps, Blob Storage, and Cloud Services require this host header value to match the origin hostname by default. This overrides the host header defined at Endpoint
  /// [priority] Priority of origin in given origin group for load balancing. Higher priorities will not be used for load balancing if any lower priority origin is healthy.Must be between 1 and 5
  /// [provisioningState] Provisioning status
  /// [sharedPrivateLinkResource] The properties of the private link resource for private origin.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [weight] Weight of the origin in given origin group for load balancing. Must be between 1 and 1000
  new({
    this.azureApiVersion,
    this.azureOrigin,
    this.deploymentStatus,
    this.enabledState,
    bool? enforceCertificateNameCheck,
    this.hostName,
    int? httpPort,
    int? httpsPort,
    this.id,
    this.name,
    this.originGroupName,
    this.originHostHeader,
    this.priority,
    this.provisioningState,
    this.sharedPrivateLinkResource,
    this.systemData,
    this.type,
    this.weight,
  }) : enforceCertificateNameCheck = enforceCertificateNameCheck ?? true,
       httpPort = httpPort ?? 80,
       httpsPort = httpsPort ?? 443;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureOrigin': ?azureOrigin?.toMap(),
      'deploymentStatus': ?deploymentStatus,
      'enabledState': ?enabledState,
      'enforceCertificateNameCheck': ?enforceCertificateNameCheck,
      'hostName': ?hostName,
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'id': ?id,
      'name': ?name,
      'originGroupName': ?originGroupName,
      'originHostHeader': ?originHostHeader,
      'priority': ?priority,
      'provisioningState': ?provisioningState,
      'sharedPrivateLinkResource': ?sharedPrivateLinkResource?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureOrigin: pulumi.decodeNullableObject(
        map['azureOrigin'],
        ResourceReferenceResponse.fromMap,
      ),
      deploymentStatus: pulumi.decodeOptional(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      enabledState: pulumi.decodeOptional(
        map['enabledState'],
        pulumi.decodeString,
      ),
      enforceCertificateNameCheck: pulumi.decodeOptional(
        map['enforceCertificateNameCheck'],
        pulumi.decodeBool,
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      httpPort: pulumi.decodeOptional(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptional(map['httpsPort'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      originGroupName: pulumi.decodeOptional(
        map['originGroupName'],
        pulumi.decodeString,
      ),
      originHostHeader: pulumi.decodeOptional(
        map['originHostHeader'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sharedPrivateLinkResource: pulumi.decodeNullableObject(
        map['sharedPrivateLinkResource'],
        SharedPrivateLinkResourcePropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      weight: pulumi.decodeOptional(map['weight'], pulumi.decodeInt),
    );
  }
}
