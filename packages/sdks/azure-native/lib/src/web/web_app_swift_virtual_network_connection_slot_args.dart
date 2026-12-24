// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_swift_virtual_network_connection_slot_args_doc}
/// The set of arguments for WebAppSwiftVirtualNetworkConnectionSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_swift_virtual_network_connection_slot_args_doc}
class const WebAppSwiftVirtualNetworkConnectionSlotArgs({
  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API will get a gateway for the production slot's Virtual Network.
  required final pulumi.Input<String> slot,

  /// The Virtual Network subnet's resource ID. This is the subnet that this Web App will join. This subnet must have a delegation to Microsoft.Web/serverFarms defined first.
  final pulumi.Input<String?>? subnetResourceId,

  /// A flag that specifies if the scale unit this Web App is on supports Swift integration.
  final pulumi.Input<bool?>? swiftSupported,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
      'subnetResourceId': ?subnetResourceId,
      'swiftSupported': ?swiftSupported,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      subnetResourceId: pulumi.decodeOptionalInput(
        map['subnetResourceId'],
        pulumi.decodeString,
      ),
      swiftSupported: pulumi.decodeOptionalInput(
        map['swiftSupported'],
        pulumi.decodeBool,
      ),
    );
  }
}
