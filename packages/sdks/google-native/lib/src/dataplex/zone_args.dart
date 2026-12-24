// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_zone_discovery_spec.dart';
import 'google_cloud_dataplex_v1_zone_resource_spec.dart';
import 'zone_type.dart';

/// {@template pulumi_dataplex_v1_zone_args_doc}
/// The set of arguments for Zone.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_zone_args_doc}
class const ZoneArgs({
  /// Optional. Description of the zone.
  final pulumi.Input<String?>? description,

  /// Optional. Specification of the discovery feature applied to data in this zone.
  final pulumi.Input<GoogleCloudDataplexV1ZoneDiscoverySpec?>? discoverySpec,

  /// Optional. User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// Optional. User defined labels for the zone.
  final pulumi.Input<Map<String, String>?>? labels,
  required final pulumi.Input<String> lakeId,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Specification of the resources that are referenced by the assets within this zone.
  required final pulumi.Input<GoogleCloudDataplexV1ZoneResourceSpec>
  resourceSpec,

  /// Immutable. The type of the zone.
  required final pulumi.Input<ZoneType> type,

  /// Required. Zone identifier. This ID will be used to generate names such as database and dataset names when publishing metadata to Hive Metastore and BigQuery. * Must contain only lowercase letters, numbers and hyphens. * Must start with a letter. * Must end with a number or a letter. * Must be between 1-63 characters. * Must be unique across all lakes from all locations in a project. * Must not be one of the reserved IDs (i.e. "default", "global-temp")
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'discoverySpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1ZoneDiscoverySpec,
            Map<String, dynamic>
          >(discoverySpec, (value) => value.toMap()),
      'displayName': ?displayName,
      'labels': ?labels,
      'lakeId': lakeId,
      'location': ?location,
      'project': ?project,
      'resourceSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1ZoneResourceSpec,
            Map<String, dynamic>
          >(resourceSpec, (value) => value.toMap()),
      'type': pulumi.Input.mapInputValue<ZoneType, String>(
        type,
        (value) => value.wireValue,
      ),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      discoverySpec: pulumi.decodeOptionalObjectInput(
        map['discoverySpec'],
        GoogleCloudDataplexV1ZoneDiscoverySpec.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lakeId: pulumi.decodeInput(map['lakeId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourceSpec: pulumi.decodeObjectInput(
        map['resourceSpec'],
        GoogleCloudDataplexV1ZoneResourceSpec.fromMap,
      ),
      type: pulumi.decodeEnumInput(map['type'], ZoneType.fromValue),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
