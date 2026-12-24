// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_service_nat_ip_configuration.dart';

/// Input properties used for looking up and filtering LinkService resources.
class const LinkServiceState({
  /// A globally unique DNS Name for your Private Link Service. You can use this alias to request a connection to your Private Link Service.
  final pulumi.Input<String?>? alias,

  /// A list of Subscription UUID/GUID's that will be automatically be able to use this Private Link Service.
  final pulumi.Input<List<String>?>? autoApprovalSubscriptionIds,

  /// The destination IP address of the Private Link Service.
  final pulumi.Input<String?>? destinationIpAddress,
  final pulumi.Input<bool?>? enableProxyProtocol,

  /// List of FQDNs allowed for the Private Link Service.
  final pulumi.Input<List<String>?>? fqdns,

  /// A list of Frontend IP Configuration IDs from a Standard Load Balancer, where traffic from the Private Link Service should be routed. You can use Load Balancer Rules to direct this traffic to appropriate backend pools where your applications are running. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? loadBalancerFrontendIpConfigurationIds,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of this Private Link Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more (up to 8) `natIpConfiguration` block as defined below.
  final pulumi.Input<List<LinkServiceNatIpConfiguration>?>? natIpConfigurations,

  /// Should the Private Link Service support the Proxy Protocol? Defaults to `false`.
  final pulumi.Input<bool?>? proxyProtocolEnabled,

  /// The name of the Resource Group where the Private Link Service should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of Subscription UUID/GUID's that will be able to see this Private Link Service.
  ///
  /// &gt; **Note:** If no Subscription IDs are specified then Azure allows every Subscription to see this Private Link Service.
  final pulumi.Input<List<String>?>? visibilitySubscriptionIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'autoApprovalSubscriptionIds': ?autoApprovalSubscriptionIds,
      'destinationIpAddress': ?destinationIpAddress,
      'enableProxyProtocol': ?enableProxyProtocol,
      'fqdns': ?fqdns,
      'loadBalancerFrontendIpConfigurationIds':
          ?loadBalancerFrontendIpConfigurationIds,
      'location': ?location,
      'name': ?name,
      'natIpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkServiceNatIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            natIpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  LinkServiceNatIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'proxyProtocolEnabled': ?proxyProtocolEnabled,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'visibilitySubscriptionIds': ?visibilitySubscriptionIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      autoApprovalSubscriptionIds: pulumi.decodeOptionalInput(
        map['autoApprovalSubscriptionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationIpAddress: pulumi.decodeOptionalInput(
        map['destinationIpAddress'],
        pulumi.decodeString,
      ),
      enableProxyProtocol: pulumi.decodeOptionalInput(
        map['enableProxyProtocol'],
        pulumi.decodeBool,
      ),
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancerFrontendIpConfigurationIds: pulumi.decodeOptionalInput(
        map['loadBalancerFrontendIpConfigurationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      natIpConfigurations: pulumi.decodeOptionalInput(
        map['natIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkServiceNatIpConfiguration.fromMap,
        ),
      ),
      proxyProtocolEnabled: pulumi.decodeOptionalInput(
        map['proxyProtocolEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      visibilitySubscriptionIds: pulumi.decodeOptionalInput(
        map['visibilitySubscriptionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
