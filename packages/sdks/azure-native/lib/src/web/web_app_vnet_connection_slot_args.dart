// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_vnet_connection_slot_args_doc}
/// The set of arguments for WebAppVnetConnectionSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_vnet_connection_slot_args_doc}
class const WebAppVnetConnectionSlotArgs({
  /// A certificate file (.cer) blob containing the public key of the private key used to authenticate a \nPoint-To-Site VPN connection.
  final pulumi.Input<String?>? certBlob,

  /// DNS servers to be used by this Virtual Network. This should be a comma-separated list of IP addresses.
  final pulumi.Input<String?>? dnsServers,

  /// Flag that is used to denote if this is VNET injection
  final pulumi.Input<bool?>? isSwift,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API will get the named virtual network for the production slot.
  required final pulumi.Input<String> slot,

  /// Name of the virtual network.
  final pulumi.Input<String?>? vnetName,

  /// The Virtual Network's resource ID.
  final pulumi.Input<String?>? vnetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certBlob': ?certBlob,
      'dnsServers': ?dnsServers,
      'isSwift': ?isSwift,
      'kind': ?kind,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
      'vnetName': ?vnetName,
      'vnetResourceId': ?vnetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certBlob: pulumi.decodeOptionalInput(
        map['certBlob'],
        pulumi.decodeString,
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        pulumi.decodeString,
      ),
      isSwift: pulumi.decodeOptionalInput(map['isSwift'], pulumi.decodeBool),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      vnetName: pulumi.decodeOptionalInput(
        map['vnetName'],
        pulumi.decodeString,
      ),
      vnetResourceId: pulumi.decodeOptionalInput(
        map['vnetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
