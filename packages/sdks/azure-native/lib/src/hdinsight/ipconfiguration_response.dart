// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_id_response.dart';

/// The ip configurations for the private link service.
class const IPConfigurationResponse({
  /// The private link IP configuration id.
  required final pulumi.Input<String> id,

  /// The name of private link IP configuration.
  required final pulumi.Input<String> name,

  /// Indicates whether this IP configuration is primary for the corresponding NIC.
  final pulumi.Input<bool?>? primary,

  /// The IP address.
  final pulumi.Input<String?>? privateIPAddress,

  /// The method that private IP address is allocated.
  final pulumi.Input<String?>? privateIPAllocationMethod,

  /// The private link configuration provisioning state, which only appears in the response.
  required final pulumi.Input<String> provisioningState,

  /// The subnet resource id.
  final pulumi.Input<ResourceIdResponse?>? subnet,

  /// The type of the private link IP configuration.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'primary': ?primary,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'provisioningState': provisioningState,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceIdResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        ResourceIdResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
