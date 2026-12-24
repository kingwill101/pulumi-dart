// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VirtualHubIp resources.
class const VirtualHubIpState({
  /// The name which should be used for this Virtual Hub IP. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIpAddress,

  /// The private IP address allocation method. Possible values are `Static` and `Dynamic` is allowed. Defaults to `Dynamic`.
  final pulumi.Input<String?>? privateIpAllocationMethod,

  /// The ID of the Public IP Address. This option is required since September 1st 2021. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? publicIpAddressId,

  /// The ID of the Subnet that the IP will reside. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subnetId,

  /// The ID of the Virtual Hub within which this IP configuration should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAllocationMethod': ?privateIpAllocationMethod,
      'publicIpAddressId': ?publicIpAddressId,
      'subnetId': ?subnetId,
      'virtualHubId': ?virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIpAllocationMethod'],
        pulumi.decodeString,
      ),
      publicIpAddressId: pulumi.decodeOptionalInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      virtualHubId: pulumi.decodeOptionalInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
