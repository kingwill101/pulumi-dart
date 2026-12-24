// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_dns_zone_config_response.dart';

/// Result data returned by getPrivateDnsZoneGroup.
class const GetPrivateDnsZoneGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// A collection of private dns zone configurations of the private dns zone group.
  final List<PrivateDnsZoneConfigResponse>? privateDnsZoneConfigs,

  /// The provisioning state of the private dns zone group resource.
  final String? provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'privateDnsZoneConfigs': ?switch (privateDnsZoneConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateDnsZoneConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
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
      privateDnsZoneConfigs: pulumi.decodeOptional(
        map['privateDnsZoneConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateDnsZoneConfigResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
