// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_config.dart';
import 'endpoint.dart';
import 'monitor_config.dart';

/// {@template pulumi_trafficmanager_profile_args_doc}
/// The set of arguments for Profile.
/// {@endtemplate}
/// {@macro pulumi_trafficmanager_profile_args_doc}
class const ProfileArgs({
  /// The list of allowed endpoint record types.
  final pulumi.Input<List<dynamic>?>? allowedEndpointRecordTypes,

  /// The DNS settings of the Traffic Manager profile.
  final pulumi.Input<DnsConfig?>? dnsConfig,

  /// The list of endpoints in the Traffic Manager profile.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<Endpoint>?>? endpoints,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/trafficManagerProfiles/{resourceName}
  final pulumi.Input<String?>? id,

  /// The Azure Region where the resource lives
  final pulumi.Input<String?>? location,

  /// Maximum number of endpoints to be returned for MultiValue routing type.
  final pulumi.Input<double?>? maxReturn,

  /// The endpoint monitoring settings of the Traffic Manager profile.
  final pulumi.Input<MonitorConfig?>? monitorConfig,

  /// The name of the resource
  final pulumi.Input<String?>? name,

  /// The name of the Traffic Manager profile.
  final pulumi.Input<String?>? profileName,

  /// The status of the Traffic Manager profile.
  final pulumi.Input<dynamic>? profileStatus,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The traffic routing method of the Traffic Manager profile.
  final pulumi.Input<dynamic>? trafficRoutingMethod,

  /// Indicates whether Traffic View is 'Enabled' or 'Disabled' for the Traffic Manager profile. Null, indicates 'Disabled'. Enabling this feature will increase the cost of the Traffic Manage profile.
  final pulumi.Input<dynamic>? trafficViewEnrollmentStatus,

  /// The type of the resource. Ex- Microsoft.Network/trafficManagerProfiles.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedEndpointRecordTypes': ?allowedEndpointRecordTypes,
      'dnsConfig':
          ?pulumi.Input.mapOptionalInputValue<DnsConfig, Map<String, dynamic>>(
            dnsConfig,
            (value) => value.toMap(),
          ),
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<Endpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) => pulumi.Input.encodeList<Endpoint, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'id': ?id,
      'location': ?location,
      'maxReturn': ?maxReturn,
      'monitorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorConfig,
            Map<String, dynamic>
          >(monitorConfig, (value) => value.toMap()),
      'name': ?name,
      'profileName': ?profileName,
      'profileStatus': ?profileStatus,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'trafficRoutingMethod': ?trafficRoutingMethod,
      'trafficViewEnrollmentStatus': ?trafficViewEnrollmentStatus,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedEndpointRecordTypes: pulumi.decodeOptionalInput(
        map['allowedEndpointRecordTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      dnsConfig: pulumi.decodeOptionalObjectInput(
        map['dnsConfig'],
        DnsConfig.fromMap,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, Endpoint.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxReturn: pulumi.decodeOptionalInput(
        map['maxReturn'],
        pulumi.decodeNumber,
      ),
      monitorConfig: pulumi.decodeOptionalObjectInput(
        map['monitorConfig'],
        MonitorConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      profileName: pulumi.decodeOptionalInput(
        map['profileName'],
        pulumi.decodeString,
      ),
      profileStatus: pulumi.decodeOptionalInput(
        map['profileStatus'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficRoutingMethod: pulumi.decodeOptionalInput(
        map['trafficRoutingMethod'],
        (value) => value,
      ),
      trafficViewEnrollmentStatus: pulumi.decodeOptionalInput(
        map['trafficViewEnrollmentStatus'],
        (value) => value,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
