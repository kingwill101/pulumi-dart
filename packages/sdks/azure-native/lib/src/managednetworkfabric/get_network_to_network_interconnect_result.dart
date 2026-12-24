// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_route_policy_information_response.dart';
import 'import_route_policy_information_response.dart';
import 'layer2_configuration_response.dart';
import 'network_to_network_interconnect_properties_response_option_blayer3_configuration.dart';
import 'npb_static_route_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNetworkToNetworkInterconnect.
class GetNetworkToNetworkInterconnectResult {
  /// Administrative state of the resource.
  final String? administrativeState;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Configuration state of the resource.
  final String? configurationState;

  /// Egress Acl. ARM resource ID of Access Control Lists.
  final String? egressAclId;

  /// Export Route Policy configuration.
  final ExportRoutePolicyInformationResponse? exportRoutePolicy;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Import Route Policy configuration.
  final ImportRoutePolicyInformationResponse? importRoutePolicy;

  /// Ingress Acl. ARM resource ID of Access Control Lists.
  final String? ingressAclId;

  /// Configuration to use NNI for Infrastructure Management. Example: True/False.
  final String? isManagementType;

  /// Common properties for Layer2 Configuration.
  final Layer2ConfigurationResponse? layer2Configuration;

  /// The name of the resource
  final String? name;

  /// Type of NNI used. Example: CE | NPB
  final String? nniType;

  /// NPB Static Route Configuration properties.
  final NpbStaticRouteConfigurationResponse? npbStaticRouteConfiguration;

  /// Common properties for Layer3Configuration.
  final NetworkToNetworkInterconnectPropertiesResponseOptionBLayer3Configuration?
  optionBLayer3Configuration;

  /// Provisioning state of the resource.
  final String? provisioningState;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Based on this option layer3 parameters are mandatory. Example: True/False
  final String? useOptionB;

  /// Creates a new [GetNetworkToNetworkInterconnectResult].
  /// [administrativeState] Administrative state of the resource.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [configurationState] Configuration state of the resource.
  /// [egressAclId] Egress Acl. ARM resource ID of Access Control Lists.
  /// [exportRoutePolicy] Export Route Policy configuration.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [importRoutePolicy] Import Route Policy configuration.
  /// [ingressAclId] Ingress Acl. ARM resource ID of Access Control Lists.
  /// [isManagementType] Configuration to use NNI for Infrastructure Management. Example: True/False.
  /// [layer2Configuration] Common properties for Layer2 Configuration.
  /// [name] The name of the resource
  /// [nniType] Type of NNI used. Example: CE | NPB
  /// [npbStaticRouteConfiguration] NPB Static Route Configuration properties.
  /// [optionBLayer3Configuration] Common properties for Layer3Configuration.
  /// [provisioningState] Provisioning state of the resource.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [useOptionB] Based on this option layer3 parameters are mandatory. Example: True/False
  new({
    this.administrativeState,
    this.azureApiVersion,
    this.configurationState,
    this.egressAclId,
    this.exportRoutePolicy,
    this.id,
    this.importRoutePolicy,
    this.ingressAclId,
    String? isManagementType,
    this.layer2Configuration,
    this.name,
    String? nniType,
    this.npbStaticRouteConfiguration,
    this.optionBLayer3Configuration,
    this.provisioningState,
    this.systemData,
    this.type,
    this.useOptionB,
  }) : isManagementType = isManagementType ?? 'True',
       nniType = nniType ?? 'CE';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeState': ?administrativeState,
      'azureApiVersion': ?azureApiVersion,
      'configurationState': ?configurationState,
      'egressAclId': ?egressAclId,
      'exportRoutePolicy': ?exportRoutePolicy?.toMap(),
      'id': ?id,
      'importRoutePolicy': ?importRoutePolicy?.toMap(),
      'ingressAclId': ?ingressAclId,
      'isManagementType': ?isManagementType,
      'layer2Configuration': ?layer2Configuration?.toMap(),
      'name': ?name,
      'nniType': ?nniType,
      'npbStaticRouteConfiguration': ?npbStaticRouteConfiguration?.toMap(),
      'optionBLayer3Configuration': ?optionBLayer3Configuration?.toMap(),
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'useOptionB': ?useOptionB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrativeState: pulumi.decodeOptional(
        map['administrativeState'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configurationState: pulumi.decodeOptional(
        map['configurationState'],
        pulumi.decodeString,
      ),
      egressAclId: pulumi.decodeOptional(
        map['egressAclId'],
        pulumi.decodeString,
      ),
      exportRoutePolicy: pulumi.decodeNullableObject(
        map['exportRoutePolicy'],
        ExportRoutePolicyInformationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importRoutePolicy: pulumi.decodeNullableObject(
        map['importRoutePolicy'],
        ImportRoutePolicyInformationResponse.fromMap,
      ),
      ingressAclId: pulumi.decodeOptional(
        map['ingressAclId'],
        pulumi.decodeString,
      ),
      isManagementType: pulumi.decodeOptional(
        map['isManagementType'],
        pulumi.decodeString,
      ),
      layer2Configuration: pulumi.decodeNullableObject(
        map['layer2Configuration'],
        Layer2ConfigurationResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nniType: pulumi.decodeOptional(map['nniType'], pulumi.decodeString),
      npbStaticRouteConfiguration: pulumi.decodeNullableObject(
        map['npbStaticRouteConfiguration'],
        NpbStaticRouteConfigurationResponse.fromMap,
      ),
      optionBLayer3Configuration: pulumi.decodeNullableObject(
        map['optionBLayer3Configuration'],
        NetworkToNetworkInterconnectPropertiesResponseOptionBLayer3Configuration
            .fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useOptionB: pulumi.decodeOptional(map['useOptionB'], pulumi.decodeString),
    );
  }
}
