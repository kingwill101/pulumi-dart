// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_update_properties.dart';
import 'registration_info.dart';
import 'resource_model_with_allowed_property_set_identity.dart';
import 'resource_model_with_allowed_property_set_plan.dart';
import 'resource_model_with_allowed_property_set_sku.dart';

/// {@template pulumi_desktopvirtualization_host_pool_args_doc}
/// The set of arguments for HostPool.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_host_pool_args_doc}
class const HostPoolArgs({
  /// The session host configuration for updating agent, monitoring agent, and stack component.
  final pulumi.Input<AgentUpdateProperties?>? agentUpdate,

  /// Custom rdp property of HostPool.
  final pulumi.Input<String?>? customRdpProperty,

  /// Description of HostPool.
  final pulumi.Input<String?>? description,

  /// Friendly name of HostPool.
  final pulumi.Input<String?>? friendlyName,

  /// The name of the host pool within the specified resource group
  final pulumi.Input<String?>? hostPoolName,

  /// HostPool type for desktop.
  required final pulumi.Input<dynamic> hostPoolType,
  final pulumi.Input<ResourceModelWithAllowedPropertySetIdentity?>? identity,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type. E.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final pulumi.Input<String?>? kind,

  /// The type of the load balancer.
  required final pulumi.Input<dynamic> loadBalancerType,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final pulumi.Input<String?>? managedBy,

  /// The max session limit of HostPool.
  final pulumi.Input<int?>? maxSessionLimit,

  /// PersonalDesktopAssignment type for HostPool.
  final pulumi.Input<dynamic>? personalDesktopAssignmentType,
  final pulumi.Input<ResourceModelWithAllowedPropertySetPlan?>? plan,

  /// The type of preferred application group type, default to Desktop Application Group
  required final pulumi.Input<dynamic> preferredAppGroupType,

  /// Enabled allows this resource to be accessed from both public and private networks, Disabled allows this resource to only be accessed via private endpoints
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The registration info of HostPool.
  final pulumi.Input<RegistrationInfo?>? registrationInfo,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The ring number of HostPool.
  final pulumi.Input<int?>? ring,
  final pulumi.Input<ResourceModelWithAllowedPropertySetSku?>? sku,

  /// ClientId for the registered Relying Party used to issue WVD SSO certificates.
  final pulumi.Input<String?>? ssoClientId,

  /// Path to Azure KeyVault storing the secret used for communication to ADFS.
  final pulumi.Input<String?>? ssoClientSecretKeyVaultPath,

  /// The type of single sign on Secret Type.
  final pulumi.Input<dynamic>? ssoSecretType,

  /// URL to customer ADFS server for signing WVD SSO certificates.
  final pulumi.Input<String?>? ssoadfsAuthority,

  /// The flag to turn on/off StartVMOnConnect feature.
  final pulumi.Input<bool?>? startVMOnConnect,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Is validation environment.
  final pulumi.Input<bool?>? validationEnvironment,

  /// VM template for sessionhosts configuration within hostpool.
  final pulumi.Input<String?>? vmTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            AgentUpdateProperties,
            Map<String, dynamic>
          >(agentUpdate, (value) => value.toMap()),
      'customRdpProperty': ?customRdpProperty,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'hostPoolName': ?hostPoolName,
      'hostPoolType': hostPoolType,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceModelWithAllowedPropertySetIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'loadBalancerType': loadBalancerType,
      'location': ?location,
      'managedBy': ?managedBy,
      'maxSessionLimit': ?maxSessionLimit,
      'personalDesktopAssignmentType': ?personalDesktopAssignmentType,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceModelWithAllowedPropertySetPlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'preferredAppGroupType': preferredAppGroupType,
      'publicNetworkAccess': ?publicNetworkAccess,
      'registrationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            RegistrationInfo,
            Map<String, dynamic>
          >(registrationInfo, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'ring': ?ring,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceModelWithAllowedPropertySetSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'ssoClientId': ?ssoClientId,
      'ssoClientSecretKeyVaultPath': ?ssoClientSecretKeyVaultPath,
      'ssoSecretType': ?ssoSecretType,
      'ssoadfsAuthority': ?ssoadfsAuthority,
      'startVMOnConnect': ?startVMOnConnect,
      'tags': ?tags,
      'validationEnvironment': ?validationEnvironment,
      'vmTemplate': ?vmTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentUpdate: pulumi.decodeOptionalObjectInput(
        map['agentUpdate'],
        AgentUpdateProperties.fromMap,
      ),
      customRdpProperty: pulumi.decodeOptionalInput(
        map['customRdpProperty'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostPoolName: pulumi.decodeOptionalInput(
        map['hostPoolName'],
        pulumi.decodeString,
      ),
      hostPoolType: pulumi.decodeInput(map['hostPoolType'], (value) => value),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ResourceModelWithAllowedPropertySetIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      loadBalancerType: pulumi.decodeInput(
        map['loadBalancerType'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      maxSessionLimit: pulumi.decodeOptionalInput(
        map['maxSessionLimit'],
        pulumi.decodeInt,
      ),
      personalDesktopAssignmentType: pulumi.decodeOptionalInput(
        map['personalDesktopAssignmentType'],
        (value) => value,
      ),
      plan: pulumi.decodeOptionalObjectInput(
        map['plan'],
        ResourceModelWithAllowedPropertySetPlan.fromMap,
      ),
      preferredAppGroupType: pulumi.decodeInput(
        map['preferredAppGroupType'],
        (value) => value,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      registrationInfo: pulumi.decodeOptionalObjectInput(
        map['registrationInfo'],
        RegistrationInfo.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ring: pulumi.decodeOptionalInput(map['ring'], pulumi.decodeInt),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        ResourceModelWithAllowedPropertySetSku.fromMap,
      ),
      ssoClientId: pulumi.decodeOptionalInput(
        map['ssoClientId'],
        pulumi.decodeString,
      ),
      ssoClientSecretKeyVaultPath: pulumi.decodeOptionalInput(
        map['ssoClientSecretKeyVaultPath'],
        pulumi.decodeString,
      ),
      ssoSecretType: pulumi.decodeOptionalInput(
        map['ssoSecretType'],
        (value) => value,
      ),
      ssoadfsAuthority: pulumi.decodeOptionalInput(
        map['ssoadfsAuthority'],
        pulumi.decodeString,
      ),
      startVMOnConnect: pulumi.decodeOptionalInput(
        map['startVMOnConnect'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validationEnvironment: pulumi.decodeOptionalInput(
        map['validationEnvironment'],
        pulumi.decodeBool,
      ),
      vmTemplate: pulumi.decodeOptionalInput(
        map['vmTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
