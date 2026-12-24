// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_response_v1.dart';

/// Properties of route target address
class const RouteTargetAddressPropertiesFormatResponse({
  /// The private IPv4 or IPv6 address of the service gateway route target address.
  final pulumi.Input<String?>? privateIPAddress,

  /// The Private IP allocation method.
  final pulumi.Input<String?>? privateIPAllocationMethod,

  /// The reference to the subnet resource.
  final pulumi.Input<SubnetResponseV1?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIPAddress': ?privateIPAddress,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetResponseV1,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetResponseV1.fromMap,
      ),
    );
  }
}
