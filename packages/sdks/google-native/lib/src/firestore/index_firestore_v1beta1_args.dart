// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_firestore_admin_v1beta1_index_field.dart';
import 'index_state.dart';

/// {@template pulumi_firestore_v1beta1_index_firestore_v1beta1_args_doc}
/// The set of arguments for Index.
/// {@endtemplate}
/// {@macro pulumi_firestore_v1beta1_index_firestore_v1beta1_args_doc}
class const IndexFirestoreV1beta1Args({
  /// The collection ID to which this index applies. Required.
  final pulumi.Input<String?>? collectionId,
  required final pulumi.Input<String> databaseId,

  /// The fields to index.
  final pulumi.Input<List<GoogleFirestoreAdminV1beta1IndexField>?>? fields,

  /// The resource name of the index. Output only.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The state of the index. Output only.
  final pulumi.Input<IndexState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': ?collectionId,
      'databaseId': databaseId,
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleFirestoreAdminV1beta1IndexField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleFirestoreAdminV1beta1IndexField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'project': ?project,
      'state': ?pulumi.Input.mapOptionalInputValue<IndexState, String>(
        state,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeOptionalInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleFirestoreAdminV1beta1IndexField.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(map['state'], IndexState.fromValue),
    );
  }
}
