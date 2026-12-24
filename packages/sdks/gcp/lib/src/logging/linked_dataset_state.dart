// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_dataset_bigquery_dataset.dart';

/// Input properties used for looking up and filtering LinkedDataset resources.
class const LinkedDatasetState({
  /// The information of a BigQuery Dataset. When a link is created, a BigQuery dataset is created along
  /// with it, in the same project as the LogBucket it's linked to. This dataset will also have BigQuery
  /// Views corresponding to the LogViews in the bucket.
  /// Structure is documented below.
  final pulumi.Input<List<LinkedDatasetBigqueryDataset>?>? bigqueryDatasets,

  /// The bucket to which the linked dataset is attached.
  final pulumi.Input<String?>? bucket,

  /// Output only. The creation timestamp of the link. A timestamp in RFC3339 UTC "Zulu" format,
  /// with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z"
  /// and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Describes this link. The maximum length of the description is 8000 characters.
  final pulumi.Input<String?>? description,

  /// Output only. The linked dataset lifecycle state.
  final pulumi.Input<String?>? lifecycleState,

  /// The id of the linked dataset.
  final pulumi.Input<String?>? linkId,

  /// The location of the linked dataset.
  final pulumi.Input<String?>? location,

  /// The resource name of the linked dataset. The name can have up to 100 characters. A valid link id
  /// (at the end of the link name) must only have alphanumeric characters and underscores within it.
  final pulumi.Input<String?>? name,

  /// The parent of the linked dataset.
  final pulumi.Input<String?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDatasets':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedDatasetBigqueryDataset>,
            List<Map<String, dynamic>>
          >(
            bigqueryDatasets,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedDatasetBigqueryDataset,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bucket': ?bucket,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'lifecycleState': ?lifecycleState,
      'linkId': ?linkId,
      'location': ?location,
      'name': ?name,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDatasets: pulumi.decodeOptionalInput(
        map['bigqueryDatasets'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkedDatasetBigqueryDataset.fromMap,
        ),
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeOptionalInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      linkId: pulumi.decodeOptionalInput(map['linkId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
    );
  }
}
