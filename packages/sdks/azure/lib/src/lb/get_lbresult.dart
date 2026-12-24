// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_lbfrontend_ip_configuration.dart';

/// Result data returned by getLB.
class const GetLBResult({
  /// A `frontendIpConfiguration` block as documented below.
  final List<GetLBFrontendIpConfiguration>? frontendIpConfigurations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure location where the Load Balancer exists.
  final String? location,

  /// The name of the Frontend IP Configuration.
  final String? name,

  /// Private IP Address to assign to the Load Balancer.
  final String? privateIpAddress,

  /// The list of private IP address assigned to the load balancer in `frontendIpConfiguration` blocks, if any.
  final List<String>? privateIpAddresses,
  final String? resourceGroupName,

  /// The SKU of the Load Balancer.
  final String? sku,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frontendIpConfigurations': ?switch (frontendIpConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLBFrontendIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddresses': ?privateIpAddresses,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frontendIpConfigurations: pulumi.decodeOptional(
        map['frontendIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLBFrontendIpConfiguration.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptional(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddresses: pulumi.decodeOptional(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
