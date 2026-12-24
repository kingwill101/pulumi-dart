// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_dataset_bigquery_dataset.dart';

/// {@template pulumi_logging_linked_dataset_linked_dataset_args_doc}
/// The set of arguments for LinkedDataset.
/// {@endtemplate}
/// {@macro pulumi_logging_linked_dataset_linked_dataset_args_doc}
class const LinkedDatasetArgs({
  /// The information of a BigQuery Dataset. When a link is created, a BigQuery dataset is created along
  /// with it, in the same project as the LogBucket it's linked to. This dataset will also have BigQuery
  /// Views corresponding to the LogViews in the bucket.
  /// Structure is documented below.
  final pulumi.Input<List<LinkedDatasetBigqueryDataset>?>? bigqueryDatasets,

  /// The bucket to which the linked dataset is attached.
  required final pulumi.Input<String> bucket,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Describes this link. The maximum length of the description is 8000 characters.
  final pulumi.Input<String?>? description,

  /// The id of the linked dataset.
  required final pulumi.Input<String> linkId,

  /// The location of the linked dataset.
  final pulumi.Input<String?>? location,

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
      'bucket': bucket,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'linkId': linkId,
      'location': ?location,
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
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      linkId: pulumi.decodeInput(map['linkId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
    );
  }
}
