// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connected_subnet_response.dart';
import 'export_route_policy_response.dart';
import 'import_route_policy_response.dart';
import 'internal_network_properties_response_bgp_configuration.dart';
import 'internal_network_properties_response_static_route_configuration.dart';
import 'system_data_response.dart';

/// Result data returned by getInternalNetwork.
class GetInternalNetworkResult {
  /// Administrative state of the resource.
  final String? administrativeState;

  /// Switch configuration description.
  final String? annotation;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// BGP configuration properties.
  final InternalNetworkPropertiesResponseBgpConfiguration? bgpConfiguration;

  /// Configuration state of the resource.
  final String? configurationState;

  /// List of Connected IPv4 Subnets.
  final List<ConnectedSubnetResponse>? connectedIPv4Subnets;

  /// List of connected IPv6 Subnets.
  final List<ConnectedSubnetResponse>? connectedIPv6Subnets;

  /// Egress Acl. ARM resource ID of Access Control Lists.
  final String? egressAclId;

  /// Export Route Policy either IPv4 or IPv6.
  final ExportRoutePolicyResponse? exportRoutePolicy;

  /// ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  final String? exportRoutePolicyId;

  /// Extension. Example: NoExtension | NPB.
  final String? extension;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Import Route Policy either IPv4 or IPv6.
  final ImportRoutePolicyResponse? importRoutePolicy;

  /// ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  final String? importRoutePolicyId;

  /// Ingress Acl. ARM resource ID of Access Control Lists.
  final String? ingressAclId;

  /// To check whether monitoring of internal network is enabled or not.
  final String? isMonitoringEnabled;

  /// Maximum transmission unit. Default value is 1500.
  final int? mtu;

  /// The name of the resource
  final String? name;

  /// Provisioning state of the resource.
  final String? provisioningState;

  /// Static Route Configuration properties.
  final InternalNetworkPropertiesResponseStaticRouteConfiguration?
  staticRouteConfiguration;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Vlan identifier. Example: 1001.
  final int? vlanId;

  /// Creates a new [GetInternalNetworkResult].
  /// [administrativeState] Administrative state of the resource.
  /// [annotation] Switch configuration description.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [bgpConfiguration] BGP configuration properties.
  /// [configurationState] Configuration state of the resource.
  /// [connectedIPv4Subnets] List of Connected IPv4 Subnets.
  /// [connectedIPv6Subnets] List of connected IPv6 Subnets.
  /// [egressAclId] Egress Acl. ARM resource ID of Access Control Lists.
  /// [exportRoutePolicy] Export Route Policy either IPv4 or IPv6.
  /// [exportRoutePolicyId] ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  /// [extension] Extension. Example: NoExtension | NPB.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [importRoutePolicy] Import Route Policy either IPv4 or IPv6.
  /// [importRoutePolicyId] ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  /// [ingressAclId] Ingress Acl. ARM resource ID of Access Control Lists.
  /// [isMonitoringEnabled] To check whether monitoring of internal network is enabled or not.
  /// [mtu] Maximum transmission unit. Default value is 1500.
  /// [name] The name of the resource
  /// [provisioningState] Provisioning state of the resource.
  /// [staticRouteConfiguration] Static Route Configuration properties.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [vlanId] Vlan identifier. Example: 1001.
  new({
    this.administrativeState,
    this.annotation,
    this.azureApiVersion,
    this.bgpConfiguration,
    this.configurationState,
    this.connectedIPv4Subnets,
    this.connectedIPv6Subnets,
    this.egressAclId,
    this.exportRoutePolicy,
    this.exportRoutePolicyId,
    String? extension,
    this.id,
    this.importRoutePolicy,
    this.importRoutePolicyId,
    this.ingressAclId,
    String? isMonitoringEnabled,
    int? mtu,
    this.name,
    this.provisioningState,
    this.staticRouteConfiguration,
    this.systemData,
    this.type,
    this.vlanId,
  }) : extension = extension ?? 'NoExtension',
       isMonitoringEnabled = isMonitoringEnabled ?? 'False',
       mtu = mtu ?? 1500;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeState': ?administrativeState,
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'bgpConfiguration': ?bgpConfiguration?.toMap(),
      'configurationState': ?configurationState,
      'connectedIPv4Subnets': ?switch (connectedIPv4Subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConnectedSubnetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connectedIPv6Subnets': ?switch (connectedIPv6Subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConnectedSubnetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'egressAclId': ?egressAclId,
      'exportRoutePolicy': ?exportRoutePolicy?.toMap(),
      'exportRoutePolicyId': ?exportRoutePolicyId,
      'extension': ?extension,
      'id': ?id,
      'importRoutePolicy': ?importRoutePolicy?.toMap(),
      'importRoutePolicyId': ?importRoutePolicyId,
      'ingressAclId': ?ingressAclId,
      'isMonitoringEnabled': ?isMonitoringEnabled,
      'mtu': ?mtu,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'staticRouteConfiguration': ?staticRouteConfiguration?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrativeState: pulumi.decodeOptional(
        map['administrativeState'],
        pulumi.decodeString,
      ),
      annotation: pulumi.decodeOptional(map['annotation'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bgpConfiguration: pulumi.decodeNullableObject(
        map['bgpConfiguration'],
        InternalNetworkPropertiesResponseBgpConfiguration.fromMap,
      ),
      configurationState: pulumi.decodeOptional(
        map['configurationState'],
        pulumi.decodeString,
      ),
      connectedIPv4Subnets: pulumi.decodeOptional(
        map['connectedIPv4Subnets'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectedSubnetResponse.fromMap),
      ),
      connectedIPv6Subnets: pulumi.decodeOptional(
        map['connectedIPv6Subnets'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectedSubnetResponse.fromMap),
      ),
      egressAclId: pulumi.decodeOptional(
        map['egressAclId'],
        pulumi.decodeString,
      ),
      exportRoutePolicy: pulumi.decodeNullableObject(
        map['exportRoutePolicy'],
        ExportRoutePolicyResponse.fromMap,
      ),
      exportRoutePolicyId: pulumi.decodeOptional(
        map['exportRoutePolicyId'],
        pulumi.decodeString,
      ),
      extension: pulumi.decodeOptional(map['extension'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importRoutePolicy: pulumi.decodeNullableObject(
        map['importRoutePolicy'],
        ImportRoutePolicyResponse.fromMap,
      ),
      importRoutePolicyId: pulumi.decodeOptional(
        map['importRoutePolicyId'],
        pulumi.decodeString,
      ),
      ingressAclId: pulumi.decodeOptional(
        map['ingressAclId'],
        pulumi.decodeString,
      ),
      isMonitoringEnabled: pulumi.decodeOptional(
        map['isMonitoringEnabled'],
        pulumi.decodeString,
      ),
      mtu: pulumi.decodeOptional(map['mtu'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      staticRouteConfiguration: pulumi.decodeNullableObject(
        map['staticRouteConfiguration'],
        InternalNetworkPropertiesResponseStaticRouteConfiguration.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vlanId: pulumi.decodeOptional(map['vlanId'], pulumi.decodeInt),
    );
  }
}
