// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_firestore_admin_v1beta2_index_field.dart';
import 'index_query_scope_firestore_v1beta2.dart';

/// {@template pulumi_firestore_v1beta2_index_firestore_v1beta2_args_doc}
/// The set of arguments for Index.
/// {@endtemplate}
/// {@macro pulumi_firestore_v1beta2_index_firestore_v1beta2_args_doc}
class const IndexFirestoreV1beta2Args({
  required final pulumi.Input<String> collectionGroupId,
  required final pulumi.Input<String> databaseId,

  /// The fields supported by this index. For composite indexes, this is always 2 or more fields. The last field entry is always for the field path `__name__`. If, on creation, `__name__` was not specified as the last field, it will be added automatically with the same direction as that of the last field defined. If the final field in a composite index is not directional, the `__name__` will be ordered ASCENDING (unless explicitly specified). For single field indexes, this will always be exactly one entry with a field path equal to the field path of the associated field.
  final pulumi.Input<List<GoogleFirestoreAdminV1beta2IndexField>?>? fields,
  final pulumi.Input<String?>? project,

  /// Indexes with a collection query scope specified allow queries against a collection that is the child of a specific document, specified at query time, and that has the same collection id. Indexes with a collection group query scope specified allow queries against all collections descended from a specific document, specified at query time, and that have the same collection id as this index.
  final pulumi.Input<IndexQueryScopeFirestoreV1beta2?>? queryScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionGroupId': collectionGroupId,
      'databaseId': databaseId,
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleFirestoreAdminV1beta2IndexField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleFirestoreAdminV1beta2IndexField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'queryScope':
          ?pulumi.Input.mapOptionalInputValue<
            IndexQueryScopeFirestoreV1beta2,
            String
          >(queryScope, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionGroupId: pulumi.decodeInput(
        map['collectionGroupId'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleFirestoreAdminV1beta2IndexField.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      queryScope: pulumi.decodeEnumOptionalInput(
        map['queryScope'],
        IndexQueryScopeFirestoreV1beta2.fromValue,
      ),
    );
  }
}
