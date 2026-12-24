// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connected_subnet.dart';
import 'export_route_policy.dart';
import 'import_route_policy.dart';
import 'internal_network_properties_bgp_configuration.dart';
import 'internal_network_properties_static_route_configuration.dart';

/// {@template pulumi_managednetworkfabric_internal_network_args_doc}
/// The set of arguments for InternalNetwork.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_internal_network_args_doc}
class InternalNetworkArgs {
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation;

  /// BGP configuration properties.
  final pulumi.Input<InternalNetworkPropertiesBgpConfiguration?>?
  bgpConfiguration;

  /// List of Connected IPv4 Subnets.
  final pulumi.Input<List<ConnectedSubnet>?>? connectedIPv4Subnets;

  /// List of connected IPv6 Subnets.
  final pulumi.Input<List<ConnectedSubnet>?>? connectedIPv6Subnets;

  /// Egress Acl. ARM resource ID of Access Control Lists.
  final pulumi.Input<String?>? egressAclId;

  /// Export Route Policy either IPv4 or IPv6.
  final pulumi.Input<ExportRoutePolicy?>? exportRoutePolicy;

  /// ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  final pulumi.Input<String?>? exportRoutePolicyId;

  /// Extension. Example: NoExtension | NPB.
  final pulumi.Input<dynamic>? extension;

  /// Import Route Policy either IPv4 or IPv6.
  final pulumi.Input<ImportRoutePolicy?>? importRoutePolicy;

  /// ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  final pulumi.Input<String?>? importRoutePolicyId;

  /// Ingress Acl. ARM resource ID of Access Control Lists.
  final pulumi.Input<String?>? ingressAclId;

  /// Name of the Internal Network.
  final pulumi.Input<String?>? internalNetworkName;

  /// To check whether monitoring of internal network is enabled or not.
  final pulumi.Input<dynamic>? isMonitoringEnabled;

  /// Name of the L3 Isolation Domain.
  final pulumi.Input<String> l3IsolationDomainName;

  /// Maximum transmission unit. Default value is 1500.
  final pulumi.Input<int?>? mtu;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Static Route Configuration properties.
  final pulumi.Input<InternalNetworkPropertiesStaticRouteConfiguration?>?
  staticRouteConfiguration;

  /// Vlan identifier. Example: 1001.
  final pulumi.Input<int> vlanId;

  /// Creates a new [InternalNetworkArgs].
  /// [annotation] Switch configuration description.
  /// [bgpConfiguration] BGP configuration properties.
  /// [connectedIPv4Subnets] List of Connected IPv4 Subnets.
  /// [connectedIPv6Subnets] List of connected IPv6 Subnets.
  /// [egressAclId] Egress Acl. ARM resource ID of Access Control Lists.
  /// [exportRoutePolicy] Export Route Policy either IPv4 or IPv6.
  /// [exportRoutePolicyId] ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  /// [extension] Extension. Example: NoExtension | NPB.
  /// [importRoutePolicy] Import Route Policy either IPv4 or IPv6.
  /// [importRoutePolicyId] ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  /// [ingressAclId] Ingress Acl. ARM resource ID of Access Control Lists.
  /// [internalNetworkName] Name of the Internal Network.
  /// [isMonitoringEnabled] To check whether monitoring of internal network is enabled or not.
  /// [l3IsolationDomainName] Name of the L3 Isolation Domain.
  /// [mtu] Maximum transmission unit. Default value is 1500.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [staticRouteConfiguration] Static Route Configuration properties.
  /// [vlanId] Vlan identifier. Example: 1001.
  new({
    this.annotation,
    this.bgpConfiguration,
    this.connectedIPv4Subnets,
    this.connectedIPv6Subnets,
    this.egressAclId,
    this.exportRoutePolicy,
    this.exportRoutePolicyId,
    pulumi.Input<dynamic>? extension,
    this.importRoutePolicy,
    this.importRoutePolicyId,
    this.ingressAclId,
    this.internalNetworkName,
    pulumi.Input<dynamic>? isMonitoringEnabled,
    required this.l3IsolationDomainName,
    pulumi.Input<int?>? mtu,
    required this.resourceGroupName,
    this.staticRouteConfiguration,
    required this.vlanId,
  }) : extension = extension ?? pulumi.Input.fromValue('NoExtension'),
       isMonitoringEnabled =
           isMonitoringEnabled ?? pulumi.Input.fromValue('False'),
       mtu = mtu ?? pulumi.Input.fromValue(1500);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'bgpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            InternalNetworkPropertiesBgpConfiguration,
            Map<String, dynamic>
          >(bgpConfiguration, (value) => value.toMap()),
      'connectedIPv4Subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectedSubnet>,
            List<Map<String, dynamic>>
          >(
            connectedIPv4Subnets,
            (value) =>
                pulumi.Input.encodeList<ConnectedSubnet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'connectedIPv6Subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectedSubnet>,
            List<Map<String, dynamic>>
          >(
            connectedIPv6Subnets,
            (value) =>
                pulumi.Input.encodeList<ConnectedSubnet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'egressAclId': ?egressAclId,
      'exportRoutePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ExportRoutePolicy,
            Map<String, dynamic>
          >(exportRoutePolicy, (value) => value.toMap()),
      'exportRoutePolicyId': ?exportRoutePolicyId,
      'extension': ?extension,
      'importRoutePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ImportRoutePolicy,
            Map<String, dynamic>
          >(importRoutePolicy, (value) => value.toMap()),
      'importRoutePolicyId': ?importRoutePolicyId,
      'ingressAclId': ?ingressAclId,
      'internalNetworkName': ?internalNetworkName,
      'isMonitoringEnabled': ?isMonitoringEnabled,
      'l3IsolationDomainName': l3IsolationDomainName,
      'mtu': ?mtu,
      'resourceGroupName': resourceGroupName,
      'staticRouteConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            InternalNetworkPropertiesStaticRouteConfiguration,
            Map<String, dynamic>
          >(staticRouteConfiguration, (value) => value.toMap()),
      'vlanId': vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      bgpConfiguration: pulumi.decodeOptionalObjectInput(
        map['bgpConfiguration'],
        InternalNetworkPropertiesBgpConfiguration.fromMap,
      ),
      connectedIPv4Subnets: pulumi.decodeOptionalInput(
        map['connectedIPv4Subnets'],
        (value) => pulumi.decodeObjectList(value, ConnectedSubnet.fromMap),
      ),
      connectedIPv6Subnets: pulumi.decodeOptionalInput(
        map['connectedIPv6Subnets'],
        (value) => pulumi.decodeObjectList(value, ConnectedSubnet.fromMap),
      ),
      egressAclId: pulumi.decodeOptionalInput(
        map['egressAclId'],
        pulumi.decodeString,
      ),
      exportRoutePolicy: pulumi.decodeOptionalObjectInput(
        map['exportRoutePolicy'],
        ExportRoutePolicy.fromMap,
      ),
      exportRoutePolicyId: pulumi.decodeOptionalInput(
        map['exportRoutePolicyId'],
        pulumi.decodeString,
      ),
      extension: pulumi.decodeOptionalInput(map['extension'], (value) => value),
      importRoutePolicy: pulumi.decodeOptionalObjectInput(
        map['importRoutePolicy'],
        ImportRoutePolicy.fromMap,
      ),
      importRoutePolicyId: pulumi.decodeOptionalInput(
        map['importRoutePolicyId'],
        pulumi.decodeString,
      ),
      ingressAclId: pulumi.decodeOptionalInput(
        map['ingressAclId'],
        pulumi.decodeString,
      ),
      internalNetworkName: pulumi.decodeOptionalInput(
        map['internalNetworkName'],
        pulumi.decodeString,
      ),
      isMonitoringEnabled: pulumi.decodeOptionalInput(
        map['isMonitoringEnabled'],
        (value) => value,
      ),
      l3IsolationDomainName: pulumi.decodeInput(
        map['l3IsolationDomainName'],
        pulumi.decodeString,
      ),
      mtu: pulumi.decodeOptionalInput(map['mtu'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      staticRouteConfiguration: pulumi.decodeOptionalObjectInput(
        map['staticRouteConfiguration'],
        InternalNetworkPropertiesStaticRouteConfiguration.fromMap,
      ),
      vlanId: pulumi.decodeInput(map['vlanId'], pulumi.decodeInt),
    );
  }
}
