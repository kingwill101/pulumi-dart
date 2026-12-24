// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datalabeling_v1beta1_input_config_response.dart';

/// Result data returned by getDataset.
class const GetDatasetResult({
  /// The names of any related resources that are blocking changes to the dataset.
  final List<String>? blockingResources,

  /// Time the dataset is created.
  final String? createTime,

  /// The number of data items in the dataset.
  final String? dataItemCount,

  /// Optional. User-provided description of the annotation specification set. The description can be up to 10000 characters long.
  final String? description,

  /// The display name of the dataset. Maximum of 64 characters.
  final String? displayName,

  /// This is populated with the original input configs where ImportData is called. It is available only after the clients import data to this dataset.
  final List<GoogleCloudDatalabelingV1beta1InputConfigResponse>? inputConfigs,

  /// Last time that the Dataset is migrated to AI Platform V2. If any of the AnnotatedDataset is migrated, the last_migration_time in Dataset is also updated.
  final String? lastMigrateTime,

  /// Dataset resource name, format is: projects/{project_id}/datasets/{dataset_id}
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockingResources': ?blockingResources,
      'createTime': ?createTime,
      'dataItemCount': ?dataItemCount,
      'description': ?description,
      'displayName': ?displayName,
      'inputConfigs': ?switch (inputConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDatalabelingV1beta1InputConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'lastMigrateTime': ?lastMigrateTime,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockingResources: pulumi.decodeOptional(
        map['blockingResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataItemCount: pulumi.decodeOptional(
        map['dataItemCount'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      inputConfigs: pulumi.decodeOptional(
        map['inputConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatalabelingV1beta1InputConfigResponse.fromMap,
        ),
      ),
      lastMigrateTime: pulumi.decodeOptional(
        map['lastMigrateTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
