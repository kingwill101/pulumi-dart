// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ipaddress_response.dart';
import 'subnet_response.dart';

/// Result data returned by getVirtualHubIpConfiguration.
class const GetVirtualHubIpConfigurationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Name of the Ip Configuration.
  final String? name,

  /// The private IP address of the IP configuration.
  final String? privateIPAddress,

  /// The private IP address allocation method.
  final String? privateIPAllocationMethod,

  /// The provisioning state of the IP configuration resource.
  final String? provisioningState,

  /// The reference to the public IP resource.
  final PublicIPAddressResponse? publicIPAddress,

  /// The reference to the subnet resource.
  final SubnetResponse? subnet,

  /// Ipconfiguration type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'privateIPAddress': ?privateIPAddress,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'provisioningState': ?provisioningState,
      'publicIPAddress': ?publicIPAddress?.toMap(),
      'subnet': ?subnet?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateIPAddress: pulumi.decodeOptional(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptional(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddress: pulumi.decodeNullableObject(
        map['publicIPAddress'],
        PublicIPAddressResponse.fromMap,
      ),
      subnet: pulumi.decodeNullableObject(
        map['subnet'],
        SubnetResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
