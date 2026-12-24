// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_update_properties_response.dart';
import 'private_endpoint_connection_response.dart';
import 'registration_info_response.dart';
import 'resource_model_with_allowed_property_set_response_identity.dart';
import 'resource_model_with_allowed_property_set_response_plan.dart';
import 'resource_model_with_allowed_property_set_response_sku.dart';
import 'system_data_response.dart';

/// Result data returned by getHostPool.
class const GetHostPoolResult({
  /// The session host configuration for updating agent, monitoring agent, and stack component.
  final AgentUpdatePropertiesResponse? agentUpdate,

  /// List of App Attach Package links.
  final List<String>? appAttachPackageReferences,

  /// List of applicationGroup links.
  final List<String>? applicationGroupReferences,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Is cloud pc resource.
  final bool? cloudPcResource,

  /// Custom rdp property of HostPool.
  final String? customRdpProperty,

  /// Description of HostPool.
  final String? description,

  /// The etag field is *not* required. If it is provided in the response body, it must also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  final String? etag,

  /// Friendly name of HostPool.
  final String? friendlyName,

  /// HostPool type for desktop.
  final String? hostPoolType,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,
  final ResourceModelWithAllowedPropertySetResponseIdentity? identity,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type. E.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final String? kind,

  /// The type of the load balancer.
  final String? loadBalancerType,

  /// The geo-location where the resource lives
  final String? location,

  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final String? managedBy,

  /// The max session limit of HostPool.
  final int? maxSessionLimit,

  /// The name of the resource
  final String? name,

  /// ObjectId of HostPool. (internal use)
  final String? objectId,

  /// PersonalDesktopAssignment type for HostPool.
  final String? personalDesktopAssignmentType,
  final ResourceModelWithAllowedPropertySetResponsePlan? plan,

  /// The type of preferred application group type, default to Desktop Application Group
  final String? preferredAppGroupType,

  /// List of private endpoint connection associated with the specified resource
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// Enabled allows this resource to be accessed from both public and private networks, Disabled allows this resource to only be accessed via private endpoints
  final String? publicNetworkAccess,

  /// The registration info of HostPool.
  final RegistrationInfoResponse? registrationInfo,

  /// The ring number of HostPool.
  final int? ring,
  final ResourceModelWithAllowedPropertySetResponseSku? sku,

  /// ClientId for the registered Relying Party used to issue WVD SSO certificates.
  final String? ssoClientId,

  /// Path to Azure KeyVault storing the secret used for communication to ADFS.
  final String? ssoClientSecretKeyVaultPath,

  /// The type of single sign on Secret Type.
  final String? ssoSecretType,

  /// URL to customer ADFS server for signing WVD SSO certificates.
  final String? ssoadfsAuthority,

  /// The flag to turn on/off StartVMOnConnect feature.
  final bool? startVMOnConnect,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Is validation environment.
  final bool? validationEnvironment,

  /// VM template for sessionhosts configuration within hostpool.
  final String? vmTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentUpdate': ?agentUpdate?.toMap(),
      'appAttachPackageReferences': ?appAttachPackageReferences,
      'applicationGroupReferences': ?applicationGroupReferences,
      'azureApiVersion': ?azureApiVersion,
      'cloudPcResource': ?cloudPcResource,
      'customRdpProperty': ?customRdpProperty,
      'description': ?description,
      'etag': ?etag,
      'friendlyName': ?friendlyName,
      'hostPoolType': ?hostPoolType,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'loadBalancerType': ?loadBalancerType,
      'location': ?location,
      'managedBy': ?managedBy,
      'maxSessionLimit': ?maxSessionLimit,
      'name': ?name,
      'objectId': ?objectId,
      'personalDesktopAssignmentType': ?personalDesktopAssignmentType,
      'plan': ?plan?.toMap(),
      'preferredAppGroupType': ?preferredAppGroupType,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'publicNetworkAccess': ?publicNetworkAccess,
      'registrationInfo': ?registrationInfo?.toMap(),
      'ring': ?ring,
      'sku': ?sku?.toMap(),
      'ssoClientId': ?ssoClientId,
      'ssoClientSecretKeyVaultPath': ?ssoClientSecretKeyVaultPath,
      'ssoSecretType': ?ssoSecretType,
      'ssoadfsAuthority': ?ssoadfsAuthority,
      'startVMOnConnect': ?startVMOnConnect,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'validationEnvironment': ?validationEnvironment,
      'vmTemplate': ?vmTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentUpdate: pulumi.decodeNullableObject(
        map['agentUpdate'],
        AgentUpdatePropertiesResponse.fromMap,
      ),
      appAttachPackageReferences: pulumi.decodeOptional(
        map['appAttachPackageReferences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      applicationGroupReferences: pulumi.decodeOptional(
        map['applicationGroupReferences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cloudPcResource: pulumi.decodeOptional(
        map['cloudPcResource'],
        pulumi.decodeBool,
      ),
      customRdpProperty: pulumi.decodeOptional(
        map['customRdpProperty'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostPoolType: pulumi.decodeOptional(
        map['hostPoolType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ResourceModelWithAllowedPropertySetResponseIdentity.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      loadBalancerType: pulumi.decodeOptional(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      maxSessionLimit: pulumi.decodeOptional(
        map['maxSessionLimit'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      personalDesktopAssignmentType: pulumi.decodeOptional(
        map['personalDesktopAssignmentType'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeNullableObject(
        map['plan'],
        ResourceModelWithAllowedPropertySetResponsePlan.fromMap,
      ),
      preferredAppGroupType: pulumi.decodeOptional(
        map['preferredAppGroupType'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      registrationInfo: pulumi.decodeNullableObject(
        map['registrationInfo'],
        RegistrationInfoResponse.fromMap,
      ),
      ring: pulumi.decodeOptional(map['ring'], pulumi.decodeInt),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        ResourceModelWithAllowedPropertySetResponseSku.fromMap,
      ),
      ssoClientId: pulumi.decodeOptional(
        map['ssoClientId'],
        pulumi.decodeString,
      ),
      ssoClientSecretKeyVaultPath: pulumi.decodeOptional(
        map['ssoClientSecretKeyVaultPath'],
        pulumi.decodeString,
      ),
      ssoSecretType: pulumi.decodeOptional(
        map['ssoSecretType'],
        pulumi.decodeString,
      ),
      ssoadfsAuthority: pulumi.decodeOptional(
        map['ssoadfsAuthority'],
        pulumi.decodeString,
      ),
      startVMOnConnect: pulumi.decodeOptional(
        map['startVMOnConnect'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validationEnvironment: pulumi.decodeOptional(
        map['validationEnvironment'],
        pulumi.decodeBool,
      ),
      vmTemplate: pulumi.decodeOptional(map['vmTemplate'], pulumi.decodeString),
    );
  }
}
