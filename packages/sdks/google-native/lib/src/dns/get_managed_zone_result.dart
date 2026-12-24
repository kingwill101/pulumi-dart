// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_cloud_logging_config_response.dart';
import 'managed_zone_dns_sec_config_response.dart';
import 'managed_zone_forwarding_config_response.dart';
import 'managed_zone_peering_config_response.dart';
import 'managed_zone_private_visibility_config_response.dart';
import 'managed_zone_reverse_lookup_config_response.dart';
import 'managed_zone_service_directory_config_response.dart';

/// Result data returned by getManagedZone.
class const GetManagedZoneResult({
  final ManagedZoneCloudLoggingConfigResponse? cloudLoggingConfig,

  /// The time that this resource was created on the server. This is in RFC3339 text format. Output only.
  final String? creationTime,

  /// A mutable string of at most 1024 characters associated with this resource for the user's convenience. Has no effect on the managed zone's function.
  final String? description,

  /// The DNS name of this managed zone, for instance "example.com.".
  final String? dnsName,

  /// DNSSEC configuration.
  final ManagedZoneDnsSecConfigResponse? dnssecConfig,

  /// The presence for this field indicates that outbound forwarding is enabled for this zone. The value of this field contains the set of destinations to forward to.
  final ManagedZoneForwardingConfigResponse? forwardingConfig,
  final String? kind,

  /// User labels.
  final Map<String, String>? labels,

  /// User assigned name for this resource. Must be unique within the project. The name must be 1-63 characters long, must begin with a letter, end with a letter or digit, and only contain lowercase letters, digits or dashes.
  final String? name,

  /// Optionally specifies the NameServerSet for this ManagedZone. A NameServerSet is a set of DNS name servers that all host the same ManagedZones. Most users leave this field unset. If you need to use this field, contact your account team.
  final String? nameServerSet,

  /// Delegate your managed_zone to these virtual name servers; defined by the server (output only)
  final List<String>? nameServers,

  /// The presence of this field indicates that DNS Peering is enabled for this zone. The value of this field contains the network to peer with.
  final ManagedZonePeeringConfigResponse? peeringConfig,

  /// For privately visible zones, the set of Virtual Private Cloud resources that the zone is visible from.
  final ManagedZonePrivateVisibilityConfigResponse? privateVisibilityConfig,

  /// The presence of this field indicates that this is a managed reverse lookup zone and Cloud DNS resolves reverse lookup queries using automatically configured records for VPC resources. This only applies to networks listed under private_visibility_config.
  final ManagedZoneReverseLookupConfigResponse? reverseLookupConfig,

  /// This field links to the associated service directory namespace. Do not set this field for public zones or forwarding zones.
  final ManagedZoneServiceDirectoryConfigResponse? serviceDirectoryConfig,

  /// The zone's visibility: public zones are exposed to the Internet, while private zones are visible only to Virtual Private Cloud resources.
  final String? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudLoggingConfig': ?cloudLoggingConfig?.toMap(),
      'creationTime': ?creationTime,
      'description': ?description,
      'dnsName': ?dnsName,
      'dnssecConfig': ?dnssecConfig?.toMap(),
      'forwardingConfig': ?forwardingConfig?.toMap(),
      'kind': ?kind,
      'labels': ?labels,
      'name': ?name,
      'nameServerSet': ?nameServerSet,
      'nameServers': ?nameServers,
      'peeringConfig': ?peeringConfig?.toMap(),
      'privateVisibilityConfig': ?privateVisibilityConfig?.toMap(),
      'reverseLookupConfig': ?reverseLookupConfig?.toMap(),
      'serviceDirectoryConfig': ?serviceDirectoryConfig?.toMap(),
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudLoggingConfig: pulumi.decodeNullableObject(
        map['cloudLoggingConfig'],
        ManagedZoneCloudLoggingConfigResponse.fromMap,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      dnssecConfig: pulumi.decodeNullableObject(
        map['dnssecConfig'],
        ManagedZoneDnsSecConfigResponse.fromMap,
      ),
      forwardingConfig: pulumi.decodeNullableObject(
        map['forwardingConfig'],
        ManagedZoneForwardingConfigResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameServerSet: pulumi.decodeOptional(
        map['nameServerSet'],
        pulumi.decodeString,
      ),
      nameServers: pulumi.decodeOptional(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      peeringConfig: pulumi.decodeNullableObject(
        map['peeringConfig'],
        ManagedZonePeeringConfigResponse.fromMap,
      ),
      privateVisibilityConfig: pulumi.decodeNullableObject(
        map['privateVisibilityConfig'],
        ManagedZonePrivateVisibilityConfigResponse.fromMap,
      ),
      reverseLookupConfig: pulumi.decodeNullableObject(
        map['reverseLookupConfig'],
        ManagedZoneReverseLookupConfigResponse.fromMap,
      ),
      serviceDirectoryConfig: pulumi.decodeNullableObject(
        map['serviceDirectoryConfig'],
        ManagedZoneServiceDirectoryConfigResponse.fromMap,
      ),
      visibility: pulumi.decodeOptional(map['visibility'], pulumi.decodeString),
    );
  }
}
