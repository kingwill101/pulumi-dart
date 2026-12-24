// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_asset_discovery_spec.dart';
import 'google_cloud_dataplex_v1_asset_resource_spec.dart';

/// {@template pulumi_dataplex_v1_asset_args_doc}
/// The set of arguments for Asset.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_asset_args_doc}
class const AssetArgs({
  /// Required. Asset identifier. This ID will be used to generate names such as table names when publishing metadata to Hive Metastore and BigQuery. * Must contain only lowercase letters, numbers and hyphens. * Must start with a letter. * Must end with a number or a letter. * Must be between 1-63 characters. * Must be unique within the zone.
  required final pulumi.Input<String> assetId,

  /// Optional. Description of the asset.
  final pulumi.Input<String?>? description,

  /// Optional. Specification of the discovery feature applied to data referenced by this asset. When this spec is left unset, the asset will use the spec set on the parent zone.
  final pulumi.Input<GoogleCloudDataplexV1AssetDiscoverySpec?>? discoverySpec,

  /// Optional. User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// Optional. User defined labels for the asset.
  final pulumi.Input<Map<String, String>?>? labels,
  required final pulumi.Input<String> lakeId,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Specification of the resource that is referenced by this asset.
  required final pulumi.Input<GoogleCloudDataplexV1AssetResourceSpec>
  resourceSpec,
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetId': assetId,
      'description': ?description,
      'discoverySpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1AssetDiscoverySpec,
            Map<String, dynamic>
          >(discoverySpec, (value) => value.toMap()),
      'displayName': ?displayName,
      'labels': ?labels,
      'lakeId': lakeId,
      'location': ?location,
      'project': ?project,
      'resourceSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1AssetResourceSpec,
            Map<String, dynamic>
          >(resourceSpec, (value) => value.toMap()),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetId: pulumi.decodeInput(map['assetId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      discoverySpec: pulumi.decodeOptionalObjectInput(
        map['discoverySpec'],
        GoogleCloudDataplexV1AssetDiscoverySpec.fromMap,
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
        GoogleCloudDataplexV1AssetResourceSpec.fromMap,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
