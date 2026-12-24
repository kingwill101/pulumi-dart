// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_response_v2.dart';
import 'virtual_network_appliance_ip_configuration_response.dart';

/// Result data returned by getVirtualNetworkAppliance.
class const GetVirtualNetworkApplianceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Bandwidth of the VirtualNetworkAppliance resource in Gbps.
  final String? bandwidthInGbps,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// A list of IPConfigurations of the virtual network appliance.
  final List<VirtualNetworkApplianceIpConfigurationResponse>? ipConfigurations,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The provisioning state of the virtual network appliance resource.
  final String? provisioningState,

  /// The resource GUID property of the virtual network appliance resource.
  final String? resourceGuid,

  /// The reference to the subnet resource.
  final SubnetResponseV2? subnet,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'bandwidthInGbps': ?bandwidthInGbps,
      'etag': ?etag,
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualNetworkApplianceIpConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'subnet': ?subnet?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bandwidthInGbps: pulumi.decodeOptional(
        map['bandwidthInGbps'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkApplianceIpConfigurationResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeNullableObject(
        map['subnet'],
        SubnetResponseV2.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
