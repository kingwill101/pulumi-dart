// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_frontend_ip_configuration.dart';

/// Input properties used for looking up and filtering LoadBalancer resources.
class const LoadBalancerState({
  /// Specifies the Edge Zone within the Azure Region where this Load Balancer should exist. Changing this forces a new Load Balancer to be created.
  final pulumi.Input<String?>? edgeZone,

  /// One or more `frontendIpConfiguration` blocks as documented below.
  ///
  /// &gt; **Note:** Azure Load Balancer does not allow the complete removal of all previously attached frontend configurations. If you have previously applied with one or more `frontendIpConfiguration` arguments, the removal of them all will result in a replacement  (destroy/create) of the Load Balancer.
  final pulumi.Input<List<LoadBalancerFrontendIpConfiguration>?>?
  frontendIpConfigurations,

  /// Specifies the supported Azure Region where the Load Balancer should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Load Balancer. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Private IP Address to assign to the Load Balancer.
  final pulumi.Input<String?>? privateIpAddress,

  /// The list of private IP address assigned to the load balancer in `frontendIpConfiguration` blocks, if any.
  final pulumi.Input<List<String>?>? privateIpAddresses,

  /// The ID of a Public IP Address which is associated with this Load Balancer.
  final pulumi.Input<String?>? publicIpAddressId,

  /// The name of the Resource Group in which to create the Load Balancer. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The SKU of the Azure Load Balancer. Accepted values are `Basic`, `Standard` and `Gateway`. Defaults to `Standard`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The `Microsoft.Network/AllowGatewayLoadBalancer` feature is required to be registered in order to use the `Gateway` SKU. The feature can only be registered by the Azure service team, please submit an [Azure support ticket](https://azure.microsoft.com/en-us/support/create-ticket/) for that.
  final pulumi.Input<String?>? sku,

  /// `skuTier` - (Optional) The SKU tier of this Load Balancer. Possible values are `Global` and `Regional`. Defaults to `Regional`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? skuTier,

  /// The ID of the Subnet which is associated with the IP Configuration.
  final pulumi.Input<String?>? subnetId,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeZone': ?edgeZone,
      'frontendIpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancerFrontendIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            frontendIpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancerFrontendIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddresses': ?privateIpAddresses,
      'publicIpAddressId': ?publicIpAddressId,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'skuTier': ?skuTier,
      'subnetId': ?subnetId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeZone: pulumi.decodeOptionalInput(
        map['edgeZone'],
        pulumi.decodeString,
      ),
      frontendIpConfigurations: pulumi.decodeOptionalInput(
        map['frontendIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          LoadBalancerFrontendIpConfiguration.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddresses: pulumi.decodeOptionalInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpAddressId: pulumi.decodeOptionalInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      skuTier: pulumi.decodeOptionalInput(map['skuTier'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
