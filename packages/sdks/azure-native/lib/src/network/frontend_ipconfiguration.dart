// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ipaddress.dart';
import 'sub_resource.dart';
import 'subnet.dart';

/// Frontend IP address of the load balancer.
class const FrontendIPConfiguration({
  /// The reference to gateway load balancer frontend IP.
  final pulumi.Input<SubResource?>? gatewayLoadBalancer,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within the set of frontend IP configurations used by the load balancer. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIPAddress,

  /// Whether the specific ipconfiguration is IPv4 or IPv6. Default is taken as IPv4.
  final pulumi.Input<dynamic>? privateIPAddressVersion,

  /// The Private IP allocation method.
  final pulumi.Input<dynamic>? privateIPAllocationMethod,

  /// The reference to the Public IP resource.
  final pulumi.Input<PublicIPAddress?>? publicIPAddress,

  /// The reference to the Public IP Prefix resource.
  final pulumi.Input<SubResource?>? publicIPPrefix,

  /// The reference to the subnet resource.
  final pulumi.Input<Subnet?>? subnet,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayLoadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(gatewayLoadBalancer, (value) => value.toMap()),
      'id': ?id,
      'name': ?name,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAddressVersion': ?privateIPAddressVersion,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddress,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'publicIPPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(publicIPPrefix, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<Subnet, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayLoadBalancer: pulumi.decodeOptionalObjectInput(
        map['gatewayLoadBalancer'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAddressVersion: pulumi.decodeOptionalInput(
        map['privateIPAddressVersion'],
        (value) => value,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        (value) => value,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        PublicIPAddress.fromMap,
      ),
      publicIPPrefix: pulumi.decodeOptionalObjectInput(
        map['publicIPPrefix'],
        SubResource.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(map['subnet'], Subnet.fromMap),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
