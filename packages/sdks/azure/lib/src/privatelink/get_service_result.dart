// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_nat_ip_configuration.dart';

/// Result data returned by getService.
class const GetServiceResult({
  /// The alias is a globally unique name for your private link service which Azure generates for you. Your can use this alias to request a connection to your private link service.
  final String? alias,

  /// The list of subscription(s) globally unique identifiers that will be auto approved to use the private link service.
  final List<String>? autoApprovalSubscriptionIds,

  /// Does the Private Link Service support the Proxy Protocol?
  final bool? enableProxyProtocol,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The list of Standard Load Balancer(SLB) resource IDs. The Private Link service is tied to the frontend IP address of a SLB. All traffic destined for the private link service will reach the frontend of the SLB. You can configure SLB rules to direct this traffic to appropriate backend pools where your applications are running.
  final List<String>? loadBalancerFrontendIpConfigurationIds,

  /// The supported Azure location where the resource exists.
  final String? location,

  /// The name of private link service NAT IP configuration.
  final String? name,

  /// The `natIpConfiguration` block as defined below.
  final List<GetServiceNatIpConfiguration>? natIpConfigurations,
  final bool? proxyProtocolEnabled,
  final String? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// The list of subscription(s) globally unique identifiers(GUID) that will be able to see the private link service.
  final List<String>? visibilitySubscriptionIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'autoApprovalSubscriptionIds': ?autoApprovalSubscriptionIds,
      'enableProxyProtocol': ?enableProxyProtocol,
      'id': ?id,
      'loadBalancerFrontendIpConfigurationIds':
          ?loadBalancerFrontendIpConfigurationIds,
      'location': ?location,
      'name': ?name,
      'natIpConfigurations': ?switch (natIpConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceNatIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'proxyProtocolEnabled': ?proxyProtocolEnabled,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'visibilitySubscriptionIds': ?visibilitySubscriptionIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      autoApprovalSubscriptionIds: pulumi.decodeOptional(
        map['autoApprovalSubscriptionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableProxyProtocol: pulumi.decodeOptional(
        map['enableProxyProtocol'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancerFrontendIpConfigurationIds: pulumi.decodeOptional(
        map['loadBalancerFrontendIpConfigurationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      natIpConfigurations: pulumi.decodeOptional(
        map['natIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceNatIpConfiguration.fromMap,
        ),
      ),
      proxyProtocolEnabled: pulumi.decodeOptional(
        map['proxyProtocolEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      visibilitySubscriptionIds: pulumi.decodeOptional(
        map['visibilitySubscriptionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
