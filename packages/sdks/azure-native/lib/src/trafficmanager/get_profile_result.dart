// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_config_response.dart';
import 'endpoint_response.dart';
import 'monitor_config_response.dart';

/// Result data returned by getProfile.
class const GetProfileResult({
  /// The list of allowed endpoint record types.
  final List<String>? allowedEndpointRecordTypes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The DNS settings of the Traffic Manager profile.
  final DnsConfigResponse? dnsConfig,

  /// The list of endpoints in the Traffic Manager profile.
  final List<EndpointResponse>? endpoints,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/trafficManagerProfiles/{resourceName}
  final String? id,

  /// The Azure Region where the resource lives
  final String? location,

  /// Maximum number of endpoints to be returned for MultiValue routing type.
  final double? maxReturn,

  /// The endpoint monitoring settings of the Traffic Manager profile.
  final MonitorConfigResponse? monitorConfig,

  /// The name of the resource
  final String? name,

  /// The status of the Traffic Manager profile.
  final String? profileStatus,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The traffic routing method of the Traffic Manager profile.
  final String? trafficRoutingMethod,

  /// Indicates whether Traffic View is 'Enabled' or 'Disabled' for the Traffic Manager profile. Null, indicates 'Disabled'. Enabling this feature will increase the cost of the Traffic Manage profile.
  final String? trafficViewEnrollmentStatus,

  /// The type of the resource. Ex- Microsoft.Network/trafficManagerProfiles.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedEndpointRecordTypes': ?allowedEndpointRecordTypes,
      'azureApiVersion': ?azureApiVersion,
      'dnsConfig': ?dnsConfig?.toMap(),
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EndpointResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'maxReturn': ?maxReturn,
      'monitorConfig': ?monitorConfig?.toMap(),
      'name': ?name,
      'profileStatus': ?profileStatus,
      'tags': ?tags,
      'trafficRoutingMethod': ?trafficRoutingMethod,
      'trafficViewEnrollmentStatus': ?trafficViewEnrollmentStatus,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedEndpointRecordTypes: pulumi.decodeOptional(
        map['allowedEndpointRecordTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dnsConfig: pulumi.decodeNullableObject(
        map['dnsConfig'],
        DnsConfigResponse.fromMap,
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, EndpointResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maxReturn: pulumi.decodeOptional(map['maxReturn'], pulumi.decodeNumber),
      monitorConfig: pulumi.decodeNullableObject(
        map['monitorConfig'],
        MonitorConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      profileStatus: pulumi.decodeOptional(
        map['profileStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficRoutingMethod: pulumi.decodeOptional(
        map['trafficRoutingMethod'],
        pulumi.decodeString,
      ),
      trafficViewEnrollmentStatus: pulumi.decodeOptional(
        map['trafficViewEnrollmentStatus'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
