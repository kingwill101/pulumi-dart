// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_object_vector.dart';

/// {@template pulumi_vectorsearch_data_object_data_object_args_doc}
/// The set of arguments for DataObject.
/// {@endtemplate}
/// {@macro pulumi_vectorsearch_data_object_data_object_args_doc}
class const DataObjectArgs({
  /// The ID of the parent Collection.
  required final pulumi.Input<String> collectionId,

  /// The JSON data of the DataObject. Must be a JSON object whose field
  /// names match the fields defined in the parent Collection's
  /// `dataSchema`.
  final pulumi.Input<String?>? data,

  /// ID of the DataObject to create.
  /// The id must be 1-63 characters long, and comply with
  /// [RFC1035](https://www.ietf.org/rfc/rfc1035.txt).
  /// Specifically, it must be 1-63 characters long and match the regular
  /// expression `a-z?`.
  required final pulumi.Input<String> dataObjectId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The etag of the DataObject, used for optimistic concurrency
  /// control on updates and deletes.
  final pulumi.Input<String?>? etag,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The vectors of the DataObject, keyed by the vector field name as
  /// defined in the parent Collection's `vectorSchema`.
  /// If a vector field is configured with a `vertexEmbeddingConfig` on
  /// the Collection, the server will populate the vector automatically
  /// from the corresponding text in `data` and the field should be
  /// omitted here.
  /// Structure is documented below.
  final pulumi.Input<List<DataObjectVector>?>? vectors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': collectionId,
      'data': ?data,
      'dataObjectId': dataObjectId,
      'deletionPolicy': ?deletionPolicy,
      'etag': ?etag,
      'location': location,
      'project': ?project,
      'vectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataObjectVector>,
            List<Map<String, dynamic>>
          >(
            vectors,
            (value) =>
                pulumi.Input.encodeList<DataObjectVector, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      dataObjectId: pulumi.decodeInput(
        map['dataObjectId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      vectors: pulumi.decodeOptionalInput(
        map['vectors'],
        (value) => pulumi.decodeObjectList(value, DataObjectVector.fromMap),
      ),
    );
  }
}
