// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet.dart';
import 'subnet_override.dart';

/// {@template pulumi_devtestlab_virtual_network_args_doc}
/// The set of arguments for VirtualNetwork.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_virtual_network_args_doc}
class const VirtualNetworkArgs({
  /// The allowed subnets of the virtual network.
  final pulumi.Input<List<Subnet>?>? allowedSubnets,

  /// The description of the virtual network.
  final pulumi.Input<String?>? description,

  /// The Microsoft.Network resource identifier of the virtual network.
  final pulumi.Input<String?>? externalProviderResourceId,

  /// The name of the lab.
  required final pulumi.Input<String> labName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the virtual network.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The subnet overrides of the virtual network.
  final pulumi.Input<List<SubnetOverride>?>? subnetOverrides,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedSubnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<Subnet>,
            List<Map<String, dynamic>>
          >(
            allowedSubnets,
            (value) => pulumi.Input.encodeList<Subnet, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'description': ?description,
      'externalProviderResourceId': ?externalProviderResourceId,
      'labName': labName,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'subnetOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubnetOverride>,
            List<Map<String, dynamic>>
          >(
            subnetOverrides,
            (value) =>
                pulumi.Input.encodeList<SubnetOverride, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedSubnets: pulumi.decodeOptionalInput(
        map['allowedSubnets'],
        (value) => pulumi.decodeObjectList(value, Subnet.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      externalProviderResourceId: pulumi.decodeOptionalInput(
        map['externalProviderResourceId'],
        pulumi.decodeString,
      ),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetOverrides: pulumi.decodeOptionalInput(
        map['subnetOverrides'],
        (value) => pulumi.decodeObjectList(value, SubnetOverride.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
