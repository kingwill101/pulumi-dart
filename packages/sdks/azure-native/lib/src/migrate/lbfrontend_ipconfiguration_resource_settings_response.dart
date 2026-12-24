// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_reference_response.dart';

/// Defines load balancer frontend IP configuration properties.
class const LBFrontendIPConfigurationResourceSettingsResponse({
  /// Gets or sets the frontend IP configuration name.
  final pulumi.Input<String?>? name,

  /// Gets or sets the IP address of the Load Balancer.This is only specified if a specific
  /// private IP address shall be allocated from the subnet specified in subnetRef.
  final pulumi.Input<String?>? privateIpAddress,

  /// Gets or sets PrivateIP allocation method (Static/Dynamic).
  final pulumi.Input<String?>? privateIpAllocationMethod,

  /// Defines reference to subnet.
  final pulumi.Input<SubnetReferenceResponse?>? subnet,

  /// Gets or sets the csv list of zones.
  final pulumi.Input<String?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAllocationMethod': ?privateIpAllocationMethod,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetReferenceResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'zones': ?zones,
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
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetReferenceResponse.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(map['zones'], pulumi.decodeString),
    );
  }
}
