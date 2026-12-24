// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_lake_metastore.dart';

/// {@template pulumi_dataplex_v1_lake_args_doc}
/// The set of arguments for Lake.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_lake_args_doc}
class const LakeArgs({
  /// Optional. Description of the lake.
  final pulumi.Input<String?>? description,

  /// Optional. User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// Optional. User-defined labels for the lake.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Required. Lake identifier. This ID will be used to generate names such as database and dataset names when publishing metadata to Hive Metastore and BigQuery. * Must contain only lowercase letters, numbers and hyphens. * Must start with a letter. * Must end with a number or a letter. * Must be between 1-63 characters. * Must be unique within the customer project / location.
  required final pulumi.Input<String> lakeId,
  final pulumi.Input<String?>? location,

  /// Optional. Settings to manage lake and Dataproc Metastore service instance association.
  final pulumi.Input<GoogleCloudDataplexV1LakeMetastore?>? metastore,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'labels': ?labels,
      'lakeId': lakeId,
      'location': ?location,
      'metastore':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1LakeMetastore,
            Map<String, dynamic>
          >(metastore, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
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
      metastore: pulumi.decodeOptionalObjectInput(
        map['metastore'],
        GoogleCloudDataplexV1LakeMetastore.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
